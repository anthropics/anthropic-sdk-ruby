# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          # Content block in a user message. Can be `text`, `image`, or `document`.
          module BetaManagedAgentsBedrockUserContentBlock
            extend Anthropic::Internal::Type::Union

            discriminator :type

            # Regular text content.
            variant :text, -> { Anthropic::Beta::Sessions::BetaManagedAgentsTextBlock }

            # Image content, specified directly as base64 data. Amazon Bedrock does not take an image by URL or by file ID.
            variant :image, -> { Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockImageBlock }

            # Document content, specified directly as base64 data or as text. Amazon Bedrock does not take a document by URL or by file ID. A base64 document must be a PDF, with `media_type` set to `application/pdf`.
            variant :document,
                    -> { Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockDocumentBlock }

            module Type
              extend Anthropic::Internal::Type::Enum

              TEXT = :text
              IMAGE = :image
              DOCUMENT = :document

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @!method self.variants
            #   @return [Array(Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockImageBlock, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockDocumentBlock)]

            # Creates a new instance of the variant class whose `type` matches the given
            # value, passing the remaining arguments to its constructor.
            #
            # @param type [Symbol, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserContentBlock::Type, String]
            #
            # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
            #
            #   @option args [String] :text The text content.
            #
            #   @option args [Anthropic::Models::Beta::Sessions::BetaManagedAgentsBase64ImageSource, Anthropic::Models::Beta::Sessions::BetaManagedAgentsBase64DocumentSource, Anthropic::Models::Beta::Sessions::BetaManagedAgentsPlainTextDocumentSource] :source The source of the image data.
            #
            #   @option args [String, nil] :context Additional context about the document for the model.
            #
            #   @option args [String, nil] :title The title of the document.
            #
            # @raise [ArgumentError]
            # @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockImageBlock, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockDocumentBlock]
            def self.new(type:, **args)
              case type.to_sym
              when :text
                Anthropic::Beta::Sessions::BetaManagedAgentsTextBlock.new(**args)
              when :image
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockImageBlock.new(**args)
              when :document
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockDocumentBlock.new(**args)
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
