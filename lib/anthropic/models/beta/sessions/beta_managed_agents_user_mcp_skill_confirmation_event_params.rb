# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsUserMCPSkillConfirmationEventParams < Anthropic::Internal::Type::BaseModel
          # @!attribute decision
          #   Whether to allow or deny the read.
          #
          #   @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionAllowParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionDenyParams]
          required :decision, union: -> { Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionParams }

          # @!attribute mcp_skill_read_id
          #   The id of the `agent.mcp_skill_read` event this confirmation answers. That event
          #   has `evaluated_permission` `ask`.
          #
          #   @return [String]
          required :mcp_skill_read_id, String

          # @!attribute type
          #
          #   @return [Symbol, :"user.mcp_skill_confirmation"]
          required :type, const: :"user.mcp_skill_confirmation"

          # @!method initialize(decision:, mcp_skill_read_id:, type: :"user.mcp_skill_confirmation")
          #   Parameters for approving or denying a pending request to read a skill. If that
          #   request has a `skill_version`, the approval covers every file in that version
          #   for this session. The approval expires if the MCP server is removed or its `url`
          #   or `skills` field changes. It can also expire once the session has many newer
          #   approvals.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserMCPSkillConfirmationEventParams}
          #   for more details.
          #
          #   @param decision [Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionAllowParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionDenyParams] Whether to allow or deny the read.
          #
          #   @param mcp_skill_read_id [String] The id of the `agent.mcp_skill_read` event this confirmation answers.
          #
          #   @param type [Symbol, :"user.mcp_skill_confirmation"]
        end
      end
    end
  end
end
