# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockUserMessageEventParams < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEventParams,
                  Anthropic::Internal::AnyHash
                )
              end

            # Array of content blocks for the user message.
            sig do
              returns(
                T::Array[
                  T.any(
                    Anthropic::Beta::Sessions::BetaManagedAgentsTextBlock,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockImageBlock,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockDocumentBlock
                  )
                ]
              )
            end
            attr_accessor :content

            sig { returns(Symbol) }
            attr_accessor :type

            # Parameters for sending a user message to the session.
            sig do
              params(
                content:
                  T::Array[
                    T.any(
                      Anthropic::Beta::Sessions::BetaManagedAgentsTextBlock::OrHash,
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockImageBlock::OrHash,
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockDocumentBlock::OrHash
                    )
                  ],
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Array of content blocks for the user message.
              content:,
              type: :"user.message"
            )
            end

            sig do
              override.returns(
                {
                  content:
                    T::Array[
                      T.any(
                        Anthropic::Beta::Sessions::BetaManagedAgentsTextBlock,
                        Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockImageBlock,
                        Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockDocumentBlock
                      )
                    ],
                  type: Symbol
                }
              )
            end
            def to_hash
            end
          end
        end
      end
    end
  end
end
