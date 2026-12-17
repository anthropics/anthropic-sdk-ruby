# typed: strong

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsUserMCPSkillConfirmationEventParams < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Sessions::BetaManagedAgentsUserMCPSkillConfirmationEventParams,
                Anthropic::Internal::AnyHash
              )
            end

          # Whether to allow or deny the read.
          sig do
            returns(
              T.any(
                Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionAllowParams,
                Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionDenyParams
              )
            )
          end
          attr_accessor :decision

          # The id of the `agent.mcp_skill_read` event this confirmation answers. That event
          # has `evaluated_permission` `ask`.
          sig { returns(String) }
          attr_accessor :mcp_skill_read_id

          sig { returns(Symbol) }
          attr_accessor :type

          # Parameters for approving or denying a pending request to read a skill. If that
          # request has a `skill_version`, the approval covers every file in that version
          # for this session. The approval expires if the MCP server is removed or its `url`
          # or `skills` field changes. It can also expire once the session has many newer
          # approvals.
          sig do
            params(
              decision:
                T.any(
                  Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionAllowParams::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionDenyParams::OrHash
                ),
              mcp_skill_read_id: String,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Whether to allow or deny the read.
            decision:,
            # The id of the `agent.mcp_skill_read` event this confirmation answers. That event
            # has `evaluated_permission` `ask`.
            mcp_skill_read_id:,
            type: :"user.mcp_skill_confirmation"
          )
          end

          sig do
            override.returns(
              {
                decision:
                  T.any(
                    Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionAllowParams,
                    Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionDenyParams
                  ),
                mcp_skill_read_id: String,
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
