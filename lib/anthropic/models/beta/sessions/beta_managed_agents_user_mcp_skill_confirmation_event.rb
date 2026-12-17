# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsUserMCPSkillConfirmationEvent < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   Unique identifier for this event.
          #
          #   @return [String]
          required :id, String

          # @!attribute decision
          #   Whether the read was allowed or denied.
          #
          #   @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionAllow, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionDeny]
          required :decision, union: -> { Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecision }

          # @!attribute mcp_skill_read_id
          #   The id of the `agent.mcp_skill_read` event this confirmation answers. That event
          #   has `evaluated_permission` `ask`.
          #
          #   @return [String]
          required :mcp_skill_read_id, String

          # @!attribute processed_at
          #   Timestamp when the confirmation was processed. Null while it is queued.
          #
          #   @return [Time, nil]
          required :processed_at, Time, nil?: true

          # @!attribute session_thread_id
          #   The subagent thread this confirmation was routed to. Null when it was routed to
          #   the primary thread.
          #
          #   @return [String, nil]
          required :session_thread_id, String, nil?: true

          # @!attribute type
          #
          #   @return [Symbol, :"user.mcp_skill_confirmation"]
          required :type, const: :"user.mcp_skill_confirmation"

          # @!method initialize(id:, decision:, mcp_skill_read_id:, processed_at:, session_thread_id:, type: :"user.mcp_skill_confirmation")
          #   An event that approves or denies the agent's pending request to read a skill
          #   from an MCP server.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserMCPSkillConfirmationEvent}
          #   for more details.
          #
          #   @param id [String] Unique identifier for this event.
          #
          #   @param decision [Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionAllow, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionDeny] Whether the read was allowed or denied.
          #
          #   @param mcp_skill_read_id [String] The id of the `agent.mcp_skill_read` event this confirmation answers.
          #
          #   @param processed_at [Time, nil] Timestamp when the confirmation was processed. Null while it is queued.
          #
          #   @param session_thread_id [String, nil] The subagent thread this confirmation was routed to.
          #
          #   @param type [Symbol, :"user.mcp_skill_confirmation"]
        end
      end
    end
  end
end
