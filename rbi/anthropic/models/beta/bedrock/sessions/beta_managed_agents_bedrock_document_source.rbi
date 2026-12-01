# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          # Union type for document source variants on Amazon Bedrock.
          module BetaManagedAgentsBedrockDocumentSource
            extend Anthropic::Internal::Type::Union

            Variants =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Sessions::BetaManagedAgentsBase64DocumentSource,
                  Anthropic::Beta::Sessions::BetaManagedAgentsPlainTextDocumentSource
                )
              end

            module Type
              extend Anthropic::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockDocumentSource::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              BASE64 =
                T.let(
                  :base64,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockDocumentSource::Type::TaggedSymbol
                )
              TEXT =
                T.let(
                  :text,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockDocumentSource::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockDocumentSource::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockDocumentSource::Variants
                ]
              )
            end
            def self.variants
            end

            # Creates a new instance of the variant class whose `type` matches the given
            # value, passing the remaining arguments to its constructor.
            sig do
              params(
                type:
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockDocumentSource::Type::OrSymbol,
                data: String,
                media_type: T.any(String, Symbol)
              ).returns(
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockDocumentSource::Variants
              )
            end
            def self.new(
              type:,
              # Base64-encoded document data.
              data:,
              # MIME type of the document (e.g., "application/pdf").
              media_type:
            )
            end
          end
        end
      end
    end
  end
end
