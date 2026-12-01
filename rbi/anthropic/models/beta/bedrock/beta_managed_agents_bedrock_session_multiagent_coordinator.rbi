# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockSessionMultiagentCoordinator < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionMultiagentCoordinator,
                Anthropic::Internal::AnyHash
              )
            end

          # Full `agent` definitions the coordinator may spawn as session threads.
          sig do
            returns(
              T::Array[
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionThreadAgent
              ]
            )
          end
          attr_accessor :agents

          sig { returns(Symbol) }
          attr_accessor :type

          # Resolved coordinator topology with full agent definitions for each roster
          # member.
          sig do
            params(
              agents:
                T::Array[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionThreadAgent::OrHash
                ],
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Full `agent` definitions the coordinator may spawn as session threads.
            agents:,
            type: :coordinator
          )
          end

          sig do
            override.returns(
              {
                agents:
                  T::Array[
                    Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionThreadAgent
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
