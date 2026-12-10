# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockAgentMCPToolResultEvent < Anthropic::Internal::Type::BaseModel
            # @!attribute id
            #   Unique identifier for this event.
            #
            #   @return [String]
            required :id, String

            # @!attribute content
            #   The result content returned by the tool.
            #
            #   @return [Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsImageBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsDocumentBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSearchResultBlock>]
            required :content,
                     -> {
                       Anthropic::Internal::Type::ArrayOf[
                         union: Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentMCPToolResultEvent::Content
                       ]
                     }

            # @!attribute is_error
            #   Whether the tool execution resulted in an error.
            #
            #   @return [Boolean]
            required :is_error, Anthropic::Internal::Type::Boolean

            # @!attribute mcp_tool_use_id
            #   The id of the `agent.mcp_tool_use` event this result corresponds to.
            #
            #   @return [String]
            required :mcp_tool_use_id, String

            # @!attribute processed_at
            #   Timestamp when this event was processed. Null while the result is queued.
            #
            #   @return [Time, nil]
            required :processed_at, Time, nil?: true

            # @!attribute type
            #
            #   @return [Symbol, :"agent.mcp_tool_result"]
            required :type, const: :"agent.mcp_tool_result"

            # @!method initialize(id:, content:, is_error:, mcp_tool_use_id:, processed_at:, type: :"agent.mcp_tool_result")
            #   Event representing the result of an MCP tool execution.
            #
            #   @param id [String] Unique identifier for this event.
            #
            #   @param content [Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsImageBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsDocumentBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSearchResultBlock>] The result content returned by the tool.
            #
            #   @param is_error [Boolean] Whether the tool execution resulted in an error.
            #
            #   @param mcp_tool_use_id [String] The id of the `agent.mcp_tool_use` event this result corresponds to.
            #
            #   @param processed_at [Time, nil] Timestamp when this event was processed. Null while the result is queued.
            #
            #   @param type [Symbol, :"agent.mcp_tool_result"]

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
              # @param type [Symbol, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentMCPToolResultEvent::Content::Type, String]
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
