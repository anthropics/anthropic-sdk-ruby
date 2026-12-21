# frozen_string_literal: true

module Anthropic
  module Helpers
    module Streaming
      class TextEvent < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, :text]
        required :type, const: :text

        # @!attribute text
        #   The text delta received in this streaming event.
        #
        #   @return [String]
        required :text, String

        # @!attribute snapshot
        #   The entire accumulated text up to this point in the stream.
        #
        #   @return [String]
        required :snapshot, String

        # @!attribute replayed
        #   Whether the response that this one resumes already sent this output.
        #
        #   @return [Boolean, nil]
        optional :replayed, Anthropic::Internal::Type::Boolean
      end

      class CitationEvent < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, :citation]
        required :type, const: :citation

        # @!attribute citation
        #   The new citation received in this streaming event.
        #
        #   @return [Anthropic::Models::CitationCharLocation, Anthropic::Models::CitationPageLocation, Anthropic::Models::CitationContentBlockLocation, Anthropic::Models::CitationsWebSearchResultLocation]
        required :citation, union: -> { Anthropic::CitationsDelta::Citation }

        # @!attribute snapshot
        #   All of the accumulated citations up to this point in the stream.
        #
        #   @return [Array<Anthropic::Models::CitationCharLocation, Anthropic::Models::CitationPageLocation, Anthropic::Models::CitationContentBlockLocation, Anthropic::Models::CitationsWebSearchResultLocation>]
        required :snapshot,
                 -> {
                   Anthropic::Internal::Type::ArrayOf[union: Anthropic::CitationsDelta::Citation]
                 }

        # @!attribute replayed
        #   Whether the response that this one resumes already sent this output.
        #
        #   @return [Boolean, nil]
        optional :replayed, Anthropic::Internal::Type::Boolean
      end

      class ThinkingEvent < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, :thinking]
        required :type, const: :thinking

        # @!attribute thinking
        #   The thinking delta received in this streaming event.
        #
        #   @return [String]
        required :thinking, String

        # @!attribute snapshot
        #   The accumulated thinking content up to this point in the stream.
        #
        #   @return [String]
        required :snapshot, String

        # @!attribute replayed
        #   Whether the response that this one resumes already sent this output.
        #
        #   @return [Boolean, nil]
        optional :replayed, Anthropic::Internal::Type::Boolean
      end

      class SignatureEvent < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, :signature]
        required :type, const: :signature

        # @!attribute signature
        #   The signature of the thinking block.
        #
        #   @return [String]
        required :signature, String
      end

      class CompactionEvent < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, :compaction]
        required :type, const: :compaction

        # @!attribute content
        #   The compacted content summary.
        #
        #   @return [String, nil]
        required :content, String, nil?: true
      end

      class InputJsonEvent < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, :input_json]
        required :type, const: :input_json

        # @!attribute partial_json
        #   A partial JSON string delta received in this streaming event.
        #
        #   Example:
        #   ```
        #   "{'location':,"
        #   ```
        #
        #   @return [String]
        required :partial_json, String

        # @!attribute snapshot
        #   The raw accumulated partial-JSON string for the tool input up to this
        #   point in the stream. Decoded into the finished block's `input` when the
        #   content block stops.
        #
        #   Example:
        #   ```
        #   '{"location":"San Francisco'
        #   ```
        #
        #   @return [Object]
        required :snapshot, Anthropic::Internal::Type::Unknown

        # @!attribute replayed
        #   Whether the response that this one resumes already sent this output.
        #
        #   @return [Boolean, nil]
        optional :replayed, Anthropic::Internal::Type::Boolean
      end

      class MessageStopEvent < Anthropic::Models::RawMessageStopEvent
        # @!attribute type
        #
        #   @return [Symbol, :message_stop]
        required :type, const: :message_stop

        # @!attribute message
        #   The completed message when streaming ends.
        #
        #   @return [Anthropic::Models::Message]
        required :message, Anthropic::Models::Message
      end

      class ContentBlockStopEvent < Anthropic::Models::RawContentBlockStopEvent
        # @!attribute index
        #   The index of the content block that has stopped streaming.
        #
        #   @return [Integer]
        required :index, Integer

        # @!attribute type
        #
        #   @return [Symbol, :content_block_stop]
        required :type, const: :content_block_stop

        # @!attribute content_block
        #   The finished block, or an `incomplete_*` block if it was cut off.
        #
        #   @return [Anthropic::Models::TextBlock, Anthropic::Models::ToolUseBlock, Anthropic::Models::Beta::BetaIncompleteTextBlock, Anthropic::Models::Beta::BetaIncompleteThinkingBlock, Anthropic::Models::Beta::BetaIncompleteToolUseBlock, Anthropic::Models::Beta::BetaIncompleteServerToolUseBlock, Anthropic::Models::Beta::BetaIncompleteMCPToolUseBlock]
        required :content_block, Anthropic::Models::ContentBlock

        # @!attribute incomplete
        #   Whether the block was cut off.
        #
        #   @return [Boolean, nil]
        optional :incomplete, Anthropic::Internal::Type::Boolean
      end
    end
  end
end
