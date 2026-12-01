# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockMultiagentCoordinator < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinator,
                Anthropic::Internal::AnyHash
              )
            end

          # Agents the coordinator may spawn as session threads, each resolved to a specific
          # version.
          sig do
            returns(T::Array[Anthropic::Beta::BetaManagedAgentsAgentReference])
          end
          attr_accessor :agents

          sig { returns(Symbol) }
          attr_accessor :type

          # Resolved coordinator topology with a concrete agent roster.
          sig do
            params(
              agents:
                T::Array[
                  Anthropic::Beta::BetaManagedAgentsAgentReference::OrHash
                ],
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Agents the coordinator may spawn as session threads, each resolved to a specific
            # version.
            agents:,
            type: :coordinator
          )
          end

          sig do
            override.returns(
              {
                agents:
                  T::Array[Anthropic::Beta::BetaManagedAgentsAgentReference],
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
