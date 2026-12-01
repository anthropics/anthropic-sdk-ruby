# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockAgentListItem < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentListItem,
                Anthropic::Internal::AnyHash
              )
            end

          # Unique identifier of the agent.
          sig { returns(String) }
          attr_accessor :id

          # When the agent was archived. Null if not archived.
          sig { returns(T.nilable(Time)) }
          attr_accessor :archived_at

          # When version 1 was created. The same on every version.
          sig { returns(Time) }
          attr_accessor :created_at

          # Model the agent uses. A list returns only the model's `id`.
          sig do
            returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentListItemModel
            )
          end
          attr_reader :model

          sig do
            params(
              model:
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentListItemModel::OrHash
            ).void
          end
          attr_writer :model

          # Human-readable name of the agent.
          sig { returns(String) }
          attr_accessor :name

          # ARN of the agent itself, not of an IAM role. It never changes. Null for an agent
          # that was created without one.
          sig { returns(T.nilable(String)) }
          attr_accessor :resource_arn

          sig { returns(Symbol) }
          attr_accessor :type

          # When this version was written.
          sig { returns(Time) }
          attr_accessor :updated_at

          # The version of the agent that this item shows. In the list of agents, it is the
          # agent's current version. In the list of an agent's versions, each item shows a
          # different version. Starts at 1 and increments when an update changes the agent.
          sig { returns(Integer) }
          attr_accessor :version

          # A Managed Agents `agent` on Amazon Bedrock, as a list returns it, with only
          # these fields. To read the other fields, such as `system`, `tools` and
          # `metadata`, retrieve the agent by its `id`, with `version` for a version that is
          # not the current one.
          sig do
            params(
              id: String,
              archived_at: T.nilable(Time),
              created_at: Time,
              model:
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentListItemModel::OrHash,
              name: String,
              resource_arn: T.nilable(String),
              updated_at: Time,
              version: Integer,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Unique identifier of the agent.
            id:,
            # When the agent was archived. Null if not archived.
            archived_at:,
            # When version 1 was created. The same on every version.
            created_at:,
            # Model the agent uses. A list returns only the model's `id`.
            model:,
            # Human-readable name of the agent.
            name:,
            # ARN of the agent itself, not of an IAM role. It never changes. Null for an agent
            # that was created without one.
            resource_arn:,
            # When this version was written.
            updated_at:,
            # The version of the agent that this item shows. In the list of agents, it is the
            # agent's current version. In the list of an agent's versions, each item shows a
            # different version. Starts at 1 and increments when an update changes the agent.
            version:,
            type: :agent
          )
          end

          sig do
            override.returns(
              {
                id: String,
                archived_at: T.nilable(Time),
                created_at: Time,
                model:
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentListItemModel,
                name: String,
                resource_arn: T.nilable(String),
                type: Symbol,
                updated_at: Time,
                version: Integer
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
