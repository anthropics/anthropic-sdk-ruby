# typed: strong

module Anthropic
  module Models
    BetaWebhookAgentArchivedEventData = Beta::BetaWebhookAgentArchivedEventData

    module Beta
      class BetaWebhookAgentArchivedEventData < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaWebhookAgentArchivedEventData,
              Anthropic::Internal::AnyHash
            )
          end

        # @deprecated Use the field named for the event's resource instead, such as `session_id` on a
        # session event.
        #
        # ID of the resource named by the prefix of `type`.
        sig { returns(String) }
        attr_accessor :id

        # ID of the agent that triggered the event.
        sig { returns(String) }
        attr_accessor :agent_id

        sig { returns(String) }
        attr_accessor :organization_id

        sig { returns(Symbol) }
        attr_accessor :type

        sig { returns(String) }
        attr_accessor :workspace_id

        sig do
          params(
            id: String,
            agent_id: String,
            organization_id: String,
            workspace_id: String,
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # ID of the resource named by the prefix of `type`.
          id:,
          # ID of the agent that triggered the event.
          agent_id:,
          organization_id:,
          workspace_id:,
          type: :"agent.archived"
        )
        end

        sig do
          override.returns(
            {
              id: String,
              agent_id: String,
              organization_id: String,
              type: Symbol,
              workspace_id: String
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
