# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          # Union type for document source variants on Amazon Bedrock.
          module BetaManagedAgentsBedrockDocumentSource
            extend Anthropic::Internal::Type::Union

            discriminator :type

            # Base64-encoded document data.
            variant :base64, -> { Anthropic::Beta::Sessions::BetaManagedAgentsBase64DocumentSource }

            # Plain text document content.
            variant :text, -> { Anthropic::Beta::Sessions::BetaManagedAgentsPlainTextDocumentSource }

            module Type
              extend Anthropic::Internal::Type::Enum

              BASE64 = :base64
              TEXT = :text

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @!method self.variants
            #   @return [Array(Anthropic::Models::Beta::Sessions::BetaManagedAgentsBase64DocumentSource, Anthropic::Models::Beta::Sessions::BetaManagedAgentsPlainTextDocumentSource)]

            # Creates a new instance of the variant class whose `type` matches the given
            # value, passing the remaining arguments to its constructor.
            #
            # @param type [Symbol, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockDocumentSource::Type, String]
            #
            # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
            #
            #   @option args [String] :data Base64-encoded document data.
            #
            #   @option args [String, Symbol, :"text/plain"] :media_type MIME type of the document (e.g., "application/pdf").
            #
            # @raise [ArgumentError]
            # @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsBase64DocumentSource, Anthropic::Models::Beta::Sessions::BetaManagedAgentsPlainTextDocumentSource]
            def self.new(type:, **args)
              case type.to_sym
              when :base64
                Anthropic::Beta::Sessions::BetaManagedAgentsBase64DocumentSource.new(**args)
              when :text
                Anthropic::Beta::Sessions::BetaManagedAgentsPlainTextDocumentSource.new(**args)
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
