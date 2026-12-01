# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          # Content block in a user message. Can be `text`, `image`, or `document`.
          module BetaManagedAgentsBedrockUserContentBlock
            extend Anthropic::Internal::Type::Union

            Variants =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Sessions::BetaManagedAgentsTextBlock,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockImageBlock,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockDocumentBlock
                )
              end

            module Type
              extend Anthropic::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserContentBlock::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              TEXT =
                T.let(
                  :text,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserContentBlock::Type::TaggedSymbol
                )
              IMAGE =
                T.let(
                  :image,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserContentBlock::Type::TaggedSymbol
                )
              DOCUMENT =
                T.let(
                  :document,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserContentBlock::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserContentBlock::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserContentBlock::Variants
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
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserContentBlock::Type::OrSymbol,
                text: String,
                source:
                  T.any(
                    Anthropic::Beta::Sessions::BetaManagedAgentsBase64ImageSource::OrHash,
                    T.any(
                      Anthropic::Beta::Sessions::BetaManagedAgentsBase64DocumentSource::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsPlainTextDocumentSource::OrHash
                    )
                  ),
                context: T.nilable(String),
                title: T.nilable(String)
              ).returns(
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserContentBlock::Variants
              )
            end
            def self.new(
              type:,
              # The text content.
              text: nil,
              # The source of the image data.
              source: nil,
              # Additional context about the document for the model.
              context: nil,
              # The title of the document.
              title: nil
            )
            end
          end
        end
      end
    end
  end
end
