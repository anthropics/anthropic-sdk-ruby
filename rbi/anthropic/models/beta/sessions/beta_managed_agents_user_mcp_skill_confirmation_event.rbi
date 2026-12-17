# typed: strong

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsUserMCPSkillConfirmationEvent < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Sessions::BetaManagedAgentsUserMCPSkillConfirmationEvent,
                Anthropic::Internal::AnyHash
              )
            end

          # Unique identifier for this event.
          sig { returns(String) }
          attr_accessor :id

          # Whether the read was allowed or denied.
          sig do
            returns(
              Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecision::Variants
            )
          end
          attr_accessor :decision

          # The id of the `agent.mcp_skill_read` event this confirmation answers. That event
          # has `evaluated_permission` `ask`.
          sig { returns(String) }
          attr_accessor :mcp_skill_read_id

          # Timestamp when the confirmation was processed. Null while it is queued.
          sig { returns(T.nilable(Time)) }
          attr_accessor :processed_at

          # The subagent thread this confirmation was routed to. Null when it was routed to
          # the primary thread.
          sig { returns(T.nilable(String)) }
          attr_accessor :session_thread_id

          sig { returns(Symbol) }
          attr_accessor :type

          # An event that approves or denies the agent's pending request to read a skill
          # from an MCP server.
          sig do
            params(
              id: String,
              decision:
                T.any(
                  Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionAllow::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionDeny::OrHash
                ),
              mcp_skill_read_id: String,
              processed_at: T.nilable(Time),
              session_thread_id: T.nilable(String),
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Unique identifier for this event.
            id:,
            # Whether the read was allowed or denied.
            decision:,
            # The id of the `agent.mcp_skill_read` event this confirmation answers. That event
            # has `evaluated_permission` `ask`.
            mcp_skill_read_id:,
            # Timestamp when the confirmation was processed. Null while it is queued.
            processed_at:,
            # The subagent thread this confirmation was routed to. Null when it was routed to
            # the primary thread.
            session_thread_id:,
            type: :"user.mcp_skill_confirmation"
          )
          end

          sig do
            override.returns(
              {
                id: String,
                decision:
                  Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecision::Variants,
                mcp_skill_read_id: String,
                processed_at: T.nilable(Time),
                session_thread_id: T.nilable(String),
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
