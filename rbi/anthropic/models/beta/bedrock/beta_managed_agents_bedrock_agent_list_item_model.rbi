# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockAgentListItemModel < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentListItemModel,
                Anthropic::Internal::AnyHash
              )
            end

          # The model that will power your agent.
          #
          # See [models](https://docs.anthropic.com/en/docs/models-overview) for additional
          # details and options.
          sig { returns(Anthropic::Beta::BetaManagedAgentsModel::Variants) }
          attr_accessor :id

          # The model of an `agent` in a list on Amazon Bedrock: its ID only. Retrieve the
          # agent to read the model's other settings.
          sig do
            params(
              id:
                T.any(Anthropic::Beta::BetaManagedAgentsModel::OrSymbol, String)
            ).returns(T.attached_class)
          end
          def self.new(
            # The model that will power your agent.
            #
            # See [models](https://docs.anthropic.com/en/docs/models-overview) for additional
            # details and options.
            id:
          )
          end

          sig do
            override.returns(
              { id: Anthropic::Beta::BetaManagedAgentsModel::Variants }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
