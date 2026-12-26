# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockUserCustomToolResultEvent < Anthropic::Internal::Type::BaseModel
            # @!attribute id
            #   Unique identifier for this event.
            #
            #   @return [String]
            required :id, String

            # @!attribute custom_tool_use_id
            #   The id of the `agent.custom_tool_use` event this result corresponds to. A
            #   `session.status_idle` event's `stop_reason.event_ids` field can also list the
            #   id, but that event can come much later, or never.
            #
            #   @return [String]
            required :custom_tool_use_id, String

            # @!attribute sent_by
            #   The caller that sent this event. Null when no sender was recorded.
            #
            #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil]
            required :sent_by,
                     union: -> { Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity },
                     nil?: true

            # @!attribute type
            #
            #   @return [Symbol, :"user.custom_tool_result"]
            required :type, const: :"user.custom_tool_result"

            # @!attribute content
            #   The result content returned by the tool.
            #
            #   @return [Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsImageBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsDocumentBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSearchResultBlock>, nil]
            optional :content,
                     -> {
                       Anthropic::Internal::Type::ArrayOf[
                         union: Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent::Content
                       ]
                     }

            # @!attribute is_error
            #   Whether the tool execution resulted in an error.
            #
            #   @return [Boolean, nil]
            optional :is_error, Anthropic::Internal::Type::Boolean

            # @!attribute processed_at
            #   Timestamp when this result was processed. Omitted while the event is queued.
            #
            #   @return [Time, nil]
            optional :processed_at, Time

            # @!attribute session_thread_id
            #   Set by the server to the subagent thread this result was routed to. Omitted when
            #   it was routed to the primary thread.
            #
            #   @return [String, nil]
            optional :session_thread_id, String

            # @!method initialize(id:, custom_tool_use_id:, sent_by:, content: nil, is_error: nil, processed_at: nil, session_thread_id: nil, type: :"user.custom_tool_result")
            #   Event sent by the client providing the result of a custom tool execution.
            #
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent}
            #   for more details.
            #
            #   @param id [String] Unique identifier for this event.
            #
            #   @param custom_tool_use_id [String] The id of the `agent.custom_tool_use` event this result corresponds to.
            #
            #   @param sent_by [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil] The caller that sent this event. Null when no sender was recorded.
            #
            #   @param content [Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsImageBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsDocumentBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSearchResultBlock>] The result content returned by the tool.
            #
            #   @param is_error [Boolean] Whether the tool execution resulted in an error.
            #
            #   @param processed_at [Time] Timestamp when this result was processed. Omitted while the event is queued.
            #
            #   @param session_thread_id [String] Set by the server to the subagent thread this result was routed to.
            #
            #   @param type [Symbol, :"user.custom_tool_result"]

            # Content block in a tool result. Can be `text`, `image`, `document`, or
            # `search_result`.
            module Content
              extend Anthropic::Internal::Type::Union

              discriminator :type

              # Regular text content.
              variant :text, -> { Anthropic::Beta::Sessions::BetaManagedAgentsTextBlock }

              # Image content specified directly as base64 data or as a reference via a URL.
              variant :image, -> { Anthropic::Beta::Sessions::BetaManagedAgentsImageBlock }

              # Document content, either specified directly as base64 data, as text, or as a reference via a URL.
              variant :document, -> { Anthropic::Beta::Sessions::BetaManagedAgentsDocumentBlock }

              # A block containing a web search result.
              variant :search_result, -> { Anthropic::Beta::Sessions::BetaManagedAgentsSearchResultBlock }

              module Type
                extend Anthropic::Internal::Type::Enum

                TEXT = :text
                IMAGE = :image
                DOCUMENT = :document
                SEARCH_RESULT = :search_result

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @!method self.variants
              #   @return [Array(Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsImageBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsDocumentBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSearchResultBlock)]

              # Creates a new instance of the variant class whose `type` matches the given
              # value, passing the remaining arguments to its constructor.
              #
              # @param type [Symbol, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent::Content::Type, String]
              #
              # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
              #
              #   @option args [String] :text The text content.
              #
              #   @option args [Anthropic::Models::Beta::Sessions::BetaManagedAgentsBase64ImageSource, Anthropic::Models::Beta::Sessions::BetaManagedAgentsURLImageSource, Anthropic::Models::Beta::Sessions::BetaManagedAgentsFileImageSource, Anthropic::Models::Beta::Sessions::BetaManagedAgentsBase64DocumentSource, Anthropic::Models::Beta::Sessions::BetaManagedAgentsPlainTextDocumentSource, Anthropic::Models::Beta::Sessions::BetaManagedAgentsURLDocumentSource, Anthropic::Models::Beta::Sessions::BetaManagedAgentsFileDocumentSource, String] :source The source of the image data.
              #
              #   @option args [String, nil] :context Additional context about the document for the model.
              #
              #   @option args [String, nil, String] :title The title of the document.
              #
              #   @option args [Anthropic::Models::Beta::Sessions::BetaManagedAgentsSearchResultCitations] :citations Citation settings for this search result.
              #
              #   @option args [Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsSearchResultContent>] :content Array of text content blocks from the search result.
              #
              # @raise [ArgumentError]
              # @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsImageBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsDocumentBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSearchResultBlock]
              def self.new(type:, **args)
                case type.to_sym
                when :text
                  Anthropic::Beta::Sessions::BetaManagedAgentsTextBlock.new(**args)
                when :image
                  Anthropic::Beta::Sessions::BetaManagedAgentsImageBlock.new(**args)
                when :document
                  Anthropic::Beta::Sessions::BetaManagedAgentsDocumentBlock.new(**args)
                when :search_result
                  Anthropic::Beta::Sessions::BetaManagedAgentsSearchResultBlock.new(**args)
                else
                  raise ArgumentError, "unknown type: #{type}"
                end
              end
            end
          end
        end
      end
    end
  end
end
