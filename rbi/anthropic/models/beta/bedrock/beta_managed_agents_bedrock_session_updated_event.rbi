# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockSessionUpdatedEvent < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionUpdatedEvent,
                Anthropic::Internal::AnyHash
              )
            end

          # Unique identifier for this event.
          sig { returns(String) }
          attr_accessor :id

          # Timestamp when the update was applied.
          sig { returns(Time) }
          attr_accessor :processed_at

          # The caller that made the update. Null when none was recorded.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Variants
              )
            )
          end
          attr_accessor :sent_by

          sig { returns(Symbol) }
          attr_accessor :type

          # The session's effective agent configuration after the update. Present only when
          # the update changed `agent` (tools or mcp_servers); when present it is the full
          # materialised snapshot, not a diff.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgent
              )
            )
          end
          attr_reader :agent

          sig do
            params(
              agent:
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgent::OrHash
            ).void
          end
          attr_writer :agent

          # The session's budget after the update: the new budget when set or replaced, or
          # null when the update removed it. Present only when the update changed the
          # budget.
          sig do
            returns(T.nilable(Anthropic::Beta::BetaManagedAgentsBudgetLimit))
          end
          attr_reader :budget

          sig do
            params(
              budget:
                T.nilable(Anthropic::Beta::BetaManagedAgentsBudgetLimit::OrHash)
            ).void
          end
          attr_writer :budget

          # The session's full metadata after the update, when this field has entries. If
          # the field is absent or `{}`, the metadata did not change or was cleared. To get
          # the metadata, read the session.
          sig { returns(T.nilable(T::Hash[Symbol, String])) }
          attr_reader :metadata

          sig { params(metadata: T::Hash[Symbol, String]).void }
          attr_writer :metadata

          # The session's new title. Present only when the update changed it.
          sig { returns(T.nilable(String)) }
          attr_reader :title

          sig { params(title: String).void }
          attr_writer :title

          # Emitted when a session update changed at least one field. The new configuration
          # applies from the next turn.
          sig do
            params(
              id: String,
              processed_at: Time,
              sent_by:
                T.nilable(
                  T.any(
                    Anthropic::Beta::Bedrock::BetaManagedAgentsPersonActor::OrHash,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsRoleActor::OrHash,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsIAMUserActor::OrHash,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsRootUserActor::OrHash
                  )
                ),
              agent:
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgent::OrHash,
              budget:
                T.nilable(
                  Anthropic::Beta::BetaManagedAgentsBudgetLimit::OrHash
                ),
              metadata: T::Hash[Symbol, String],
              title: String,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Unique identifier for this event.
            id:,
            # Timestamp when the update was applied.
            processed_at:,
            # The caller that made the update. Null when none was recorded.
            sent_by:,
            # The session's effective agent configuration after the update. Present only when
            # the update changed `agent` (tools or mcp_servers); when present it is the full
            # materialised snapshot, not a diff.
            agent: nil,
            # The session's budget after the update: the new budget when set or replaced, or
            # null when the update removed it. Present only when the update changed the
            # budget.
            budget: nil,
            # The session's full metadata after the update, when this field has entries. If
            # the field is absent or `{}`, the metadata did not change or was cleared. To get
            # the metadata, read the session.
            metadata: nil,
            # The session's new title. Present only when the update changed it.
            title: nil,
            type: :"session.updated"
          )
          end

          sig do
            override.returns(
              {
                id: String,
                processed_at: Time,
                sent_by:
                  T.nilable(
                    Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Variants
                  ),
                type: Symbol,
                agent:
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgent,
                budget:
                  T.nilable(Anthropic::Beta::BetaManagedAgentsBudgetLimit),
                metadata: T::Hash[Symbol, String],
                title: String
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
