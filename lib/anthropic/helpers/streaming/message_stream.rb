# frozen_string_literal: true

module Anthropic
  module Helpers
    module Streaming
      # @api private
      #
      # MessageStream provides a Ruby Enumerable interface over Server-Sent Events from
      # the Anthropic API, yielding a mix of raw streaming events and higher-level typed
      # events while maintaining accumulated message state throughout the stream lifecycle.
      #
      #
      # @generic Elem
      class MessageStream
        include Anthropic::Internal::Type::BaseStream

        # @api private
        #
        # Consumes raw stream events and yields a mix of raw and higher-level typed events while
        # maintaining accumulated message state. This is what's called when you run `each` on the
        # stream.
        #
        # @return [Enumerable<generic<Elem>>]
        private def iterator
          # Closing this stream closes the raw stream, which ends the request.
          @iterator ||= Anthropic::Internal::Util.chain_fused(@raw_stream.to_enum) do |y|
            @raw_stream.each do |raw_event|
              # An event of a type this version doesn't know arrives as the closest known class, with
              # `type` left as a String.
              unless raw_event.type.is_a?(Symbol)
                y << raw_event
                next
              end

              @accumated_message_snapshot =
                Anthropic::Helpers::Tracing.accumulate_streamed_message(@raw_stream) do
                  accumulate_event(event: raw_event, current_snapshot: @accumated_message_snapshot)
                end
              events_to_yield = build_events(event: raw_event, message_snapshot: @accumated_message_snapshot)
              events_to_yield.each(&y)
            end
          end
        end

        # @api public
        #
        # Blocks until the stream has been consumed
        #
        # @return [void]
        def until_done = each {} # rubocop:disable Lint/EmptyBlock

        # @api public
        #
        # Returns an enumerable of text deltas from the streaming response, without replayed text.
        #
        # @return [Enumerable<String>]
        def text
          Anthropic::Internal::Util.chain_fused(@iterator) do |y|
            @iterator.each do |event|
              next if event in {replayed: true}

              if event.type == :content_block_delta && event.delta.type == :text_delta
                y << event.delta.text
              end
            end
          end
        end

        # @api public
        #
        # Returns the complete accumulated Message object after stream completion.
        #
        # @return [Anthropic::Models::Message, Anthropic::Models::Beta::BetaMessage]
        def accumulated_message
          until_done
          parse_content_blocks!(@accumated_message_snapshot)
          @accumated_message_snapshot
        end

        # @api public
        #
        # Returns all text content blocks concatenated into a single string.
        # NOTE: Currently the API will only respond with a single content block.
        #
        # @return [String]
        def accumulated_text
          message = accumulated_message
          message.content.map { _1.type == :text ? _1.text : nil }.join
        end

        # @api private
        #
        # Builds up a complete Message object as streaming events arrive.
        #
        # @param event [Anthropic::Models::RawMessageStreamEvent] the raw streaming event to process
        # @param current_snapshot [Anthropic::Models::Message, nil] current accumulated message state
        #
        # @return [Anthropic::Models::Message] updated message snapshot with event applied
        private def accumulate_event(event:, current_snapshot:)
          case event
          in Anthropic::Models::RawMessageStreamEvent | Anthropic::Models::BetaRawMessageStreamEvent
            nil
          else
            message = "Expected event to be a variant of RawMessageStreamEvent, got #{event.class}"
            raise ArgumentError.new(message)
          end

          case event
          in Anthropic::Models::RawMessageStartEvent
            # `coerce` returns `event.message` itself when it is already a Message, so the snapshot *is*
            # the message_start event's message and the branches below mutate it in place rather than
            # an isolated copy.
            return Anthropic::Internal::Type::Converter.coerce(Anthropic::Models::Message, event.message)
          in Anthropic::Models::BetaRawMessageStartEvent
            return Anthropic::Internal::Type::Converter.coerce(Anthropic::Models::BetaMessage, event.message)
          in Anthropic::Models::RawContentBlockStartEvent | Anthropic::Models::BetaRawContentBlockStartEvent
            current_snapshot.content = (current_snapshot.content || []) + [event.content_block]
            current_snapshot.incomplete_content = [] if current_snapshot in {incomplete_content: [_, *]}

            # The final hop's fallback block names the model that served the response —
            # keeps the snapshot consistent with the relabeled non-streaming message.
            current_snapshot.model = event.content_block.to.model if event.content_block.type == :fallback
          in Anthropic::Models::RawContentBlockDeltaEvent | Anthropic::Models::BetaRawContentBlockDeltaEvent
            content = current_snapshot.content[event.index]

            case (delta = event.delta)
            in {type: String}
              nil
            in Anthropic::Models::TextDelta | Anthropic::Models::BetaTextDelta if content.type == :text
              content.text += delta.text
            in Anthropic::Models::InputJSONDelta | Anthropic::Models::BetaInputJSONDelta if tracks_tool_input?(content)
              # `input` itself is the partial-JSON buffer mid-stream: it starts as the
              # `{}` placeholder from content_block_start and holds the raw String once
              # the first delta lands (server/MCP tool blocks have no `_json_buf`).
              json_buf = content.input.is_a?(String) ? content.input : ""
              json_buf += delta.partial_json

              content.input = json_buf
            in Anthropic::Models::CitationsDelta | Anthropic::Models::BetaCitationsDelta if content.type == :text
              content.citations ||= []
              content.citations << delta.citation
            in Anthropic::Models::ThinkingDelta | Anthropic::Models::BetaThinkingDelta if content.type == :thinking
              content.thinking += delta.thinking
            in Anthropic::Models::SignatureDelta | Anthropic::Models::BetaSignatureDelta if content.type == :thinking
              content.signature = delta.signature
            in Anthropic::Models::BetaCompactionContentBlockDelta if content.type == :compaction
              # The generated setters cannot take a nil: a failed compaction keeps the null
              # placeholder from content_block_start.
              content.content = delta.content unless delta.content.nil?
              content.encrypted_content = delta.encrypted_content unless delta.encrypted_content.nil?
            else
            end
          in Anthropic::Models::BetaRawContentBlockStopEvent if event.incomplete
            current_snapshot.incomplete_content = incomplete_content(current_snapshot.content.delete_at(event.index))
          in Anthropic::Models::RawContentBlockStopEvent | Anthropic::Models::BetaRawContentBlockStopEvent
            # The input_json_delta arm above buffers into `input` as a raw String so the
            # streaming `input_json` events can expose the partial snapshot verbatim; the
            # finished block must carry the decoded object, as in the non-streaming
            # message and the other SDKs' accumulators.
            case current_snapshot.content[event.index]
            in {input: String => raw} => content if tracks_tool_input?(content)
              begin
                content.input = decode_tool_use_input(raw)
              rescue JSON::ParserError
                # malformed complete input JSON from the server: leave the raw buffer
              end
            else
            end
          in Anthropic::Models::RawMessageDeltaEvent | Anthropic::Models::BetaRawMessageDeltaEvent
            # message_start already seeds the null placeholders for these, and the
            # generated setters cannot take a nil, so skip the ones the event omits.
            current_snapshot.stop_reason = event.delta.stop_reason unless event.delta.stop_reason.nil?
            current_snapshot.stop_sequence = event.delta.stop_sequence unless event.delta.stop_sequence.nil?
            current_snapshot.stop_details = event.delta.stop_details unless event.delta.stop_details.nil?

            # Only reported once a container actually ran, and never on message_start.
            current_snapshot.container = event.delta.container unless event.delta.container.nil?

            current_snapshot.usage.output_tokens = event.usage.output_tokens

            # The message_delta usage is authoritative for the final counts; carry every
            # field the event reports (only when present, so we never clobber the
            # message_start values with nils).
            unless event.usage.input_tokens.nil?
              current_snapshot.usage.input_tokens = event.usage.input_tokens
            end
            unless event.usage.cache_creation_input_tokens.nil?
              current_snapshot.usage.cache_creation_input_tokens = event.usage.cache_creation_input_tokens
            end
            unless event.usage.cache_read_input_tokens.nil?
              current_snapshot.usage.cache_read_input_tokens = event.usage.cache_read_input_tokens
            end
            unless event.usage.server_tool_use.nil?
              current_snapshot.usage.server_tool_use = event.usage.server_tool_use
            end
            unless event.usage.output_tokens_details.nil?
              current_snapshot.usage.output_tokens_details = event.usage.output_tokens_details
            end

            if event.is_a?(Anthropic::Models::BetaRawMessageDeltaEvent)
              unless event.usage.iterations.nil?
                current_snapshot.usage.iterations = event.usage.iterations
              end
              unless event.usage.fallback_credit.nil?
                current_snapshot.usage.fallback_credit = event.usage.fallback_credit
              end
              # Applied context-management edits ride on the event, not on `delta`.
              unless event.context_management.nil?
                current_snapshot.context_management = event.context_management
              end
              # A mid-stream model fallback re-reports input transformations on the
              # event; when absent the list from `message_start` stands.
              unless event.input_transformations.nil?
                current_snapshot.input_transformations = event.input_transformations
              end
            end
          else
          end

          current_snapshot
        end

        # @api private
        #
        # Determines which events to yield for a given raw streaming event.
        #
        # May transform events into higher-level types (TextEvent, InputJsonEvent),
        # pass through raw events unchanged, or produce multiple events.
        #
        # @param event [Anthropic::Models::RawMessageStreamEvent] the raw event to process
        # @param message_snapshot [Anthropic::Models::Message] current accumulated message state
        #
        # @return [Array<Object>] events to yield (mix of raw and typed events)
        private def build_events(event:, message_snapshot:)
          events_to_yield = []

          case event
          in Anthropic::Models::RawMessageStopEvent | Anthropic::Models::BetaRawMessageStopEvent
            events_to_yield << MessageStopEvent.new(
              type: :message_stop,
              message: message_snapshot
            )
          in Anthropic::Models::RawContentBlockDeltaEvent | Anthropic::Models::BetaRawContentBlockDeltaEvent
            events_to_yield << event
            content_block = message_snapshot.content[event.index]
            replayed = event.to_h.slice(:replayed)

            case (delta = event.delta)
            in {type: String}
              nil
            in Anthropic::Models::TextDelta | Anthropic::Models::BetaTextDelta if content_block.type == :text
              events_to_yield << Anthropic::Streaming::TextEvent.new(
                type: :text,
                text: delta.text,
                snapshot: content_block.text,
                **replayed
              )
            in Anthropic::Models::InputJSONDelta | Anthropic::Models::BetaInputJSONDelta if tracks_tool_input?(content_block)
              events_to_yield << Anthropic::Streaming::InputJsonEvent.new(
                type: :input_json,
                partial_json: delta.partial_json,
                snapshot: content_block.input,
                **replayed
              )
            in Anthropic::Models::CitationsDelta | Anthropic::Models::BetaCitationsDelta if content_block.type == :text
              events_to_yield << Anthropic::Streaming::CitationEvent.new(
                type: :citation,
                citation: delta.citation,
                snapshot: content_block.citations || [],
                **replayed
              )
            in Anthropic::Models::ThinkingDelta | Anthropic::Models::BetaThinkingDelta if content_block.type == :thinking
              events_to_yield << Anthropic::Streaming::ThinkingEvent.new(
                type: :thinking,
                thinking: delta.thinking,
                snapshot: content_block.thinking,
                **replayed
              )
            in Anthropic::Models::SignatureDelta | Anthropic::Models::BetaSignatureDelta if content_block.type == :thinking
              events_to_yield << Anthropic::Streaming::SignatureEvent.new(
                type: :signature,
                signature: content_block.signature
              )
            in Anthropic::Models::BetaCompactionContentBlockDelta if content_block.type == :compaction
              # `new` goes through the same setters, so a failed compaction's nil is left out.
              events_to_yield << Anthropic::Streaming::CompactionEvent.new(
                {type: :compaction, content: content_block.content}.compact
              )
            else
            end
          in Anthropic::Models::RawContentBlockStopEvent | Anthropic::Models::BetaRawContentBlockStopEvent
            incomplete = event.incomplete if event.respond_to?(:incomplete)
            content_block = incomplete ? message_snapshot.incomplete_content.first : message_snapshot.content[event.index]

            if content_block
              events_to_yield << Anthropic::Streaming::ContentBlockStopEvent.new(
                type: :content_block_stop,
                index: event.index,
                content_block: content_block,
                **event.to_h.slice(:incomplete)
              )
            end
          else
            events_to_yield << event
          end

          events_to_yield
        end

        # @api private
        #
        # Content block types whose `input` streams in as input_json_delta events.
        TOOL_INPUT_BLOCK_TYPES = [:tool_use, :server_tool_use, :mcp_tool_use].freeze

        # @api private
        #
        # @param content_block [Object]
        #
        # @return [Boolean]
        private def tracks_tool_input?(content_block)
          TOOL_INPUT_BLOCK_TYPES.include?(content_block.type)
        end

        # @api private
        #
        # Decodes a tool-use block's buffered partial-JSON input. An empty buffer
        # means a no-argument tool call, which the wire encodes as an empty object.
        #
        # @param raw [String]
        #
        # @return [Hash{Symbol=>Object}]
        private def decode_tool_use_input(raw)
          raw.empty? ? {} : JSON.parse(raw, symbolize_names: true)
        end

        # @api private
        #
        # The `incomplete_content` of a message in which `block` was cut off.
        #
        # @param block [Anthropic::Models::Beta::BetaContentBlock]
        #
        # @return [Array<Anthropic::Models::Beta::BetaIncompleteContentBlock>]
        private def incomplete_content(block)
          item = JSON.parse(block.to_json, symbolize_names: true)
          case block.type
          in :text
            item[:citations] = nil if item[:citations].to_a.empty?
          in :thinking
            item.delete(:signature)
          in :tool_use | :server_tool_use | :mcp_tool_use
            item[:tool_use_id] = item.delete(:id)
            item[:partial_json] = block.input.is_a?(String) ? block.input : ""
            item.delete(:input)
          else
            return []
          end
          item[:type] = :"incomplete_#{block.type}"
          [Anthropic::Internal::Type::Converter.coerce(Anthropic::Beta::BetaIncompleteContentBlock, item)]
        end

        # @api private
        #
        # Parse tool use blocks and text blocks with structured output in the message.
        # A block is kept as it arrived, with only `parsed` added to it.
        #
        # @param message [Anthropic::Models::Message] The message to parse
        #
        # @return [Anthropic::Models::Message] The message with parsed content
        private def parse_content_blocks!(message)
          return message unless message&.content

          # rubocop:disable Metrics/BlockLength
          message.content.each do |content|
            case content.type
            when :tool_use
              next unless (tool = @tools[content.name])

              parsed =
                begin
                  parsed_input = if content.input.is_a?(String)
                    decode_tool_use_input(content.input)
                  else
                    content.input
                  end

                  Anthropic::Internal::Type::Converter.coerce(tool, parsed_input)
                rescue StandardError => e
                  e
                end

              content.parsed = parsed
            when :text
              next unless (model = @models.first&.last)

              parsed =
                begin
                  json = JSON.parse(content.text, symbolize_names: true)
                  Anthropic::Internal::Type::Converter.coerce(model, json)
                rescue StandardError => e
                  {error: e.message}
                end

              content.parsed = parsed
            end
          end
          # rubocop:enable Metrics/BlockLength

          message
        end

        # @api private
        #
        # @param raw_stream [Anthropic::Internal::Type::BaseStream]
        #
        # @param tools [Hash{String=>Class}] Mapping of tool names to model classes
        #
        # @param models [Hash{String=>Class}] Mapping of tool names to model classes
        def initialize(raw_stream:, tools: {}, models: {})
          # The underlying Server-Sent Event stream from the Anthropic API.
          @raw_stream = raw_stream
          # Accumulated message state that builds up as events are processed.
          @accumated_message_snapshot = nil
          # Mapping of tool names to model classes for parsing.
          @tools = tools
          @models = models
          # Lazy enumerable that transforms raw events into consumable events.
          @iterator = iterator
          @status = raw_stream.status
          @headers = raw_stream.headers
          @model = raw_stream.instance_variable_get(:@model)
        end
      end
    end
  end
end
