# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsSendBedrockSessionEvents < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsSendBedrockSessionEvents,
                  Anthropic::Internal::AnyHash
                )
              end

            # Sent events
            sig do
              returns(
                T::Array[
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockInputEvent::Variants
                ]
              )
            end
            attr_accessor :data

            # Events that were successfully sent to the session.
            sig do
              params(
                data:
                  T::Array[
                    T.any(
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent::OrHash,
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserInterruptEvent::OrHash,
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent::OrHash,
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSystemMessageEvent::OrHash,
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEvent::OrHash
                    )
                  ]
              ).returns(T.attached_class)
            end
            def self.new(
              # Sent events
              data:
            )
            end

            sig do
              override.returns(
                {
                  data:
                    T::Array[
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockInputEvent::Variants
                    ]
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
