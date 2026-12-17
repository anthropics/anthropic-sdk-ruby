# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsAgentMCPSkillReadEvent < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   Unique identifier for this event.
          #
          #   @return [String]
          required :id, String

          # @!attribute evaluated_permission
          #   The result of the permission check for this read. If the result is `ask`, the
          #   agent will wait for a `user.mcp_skill_confirmation` event.
          #
          #   @return [Symbol, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentEvaluatedPermission]
          required :evaluated_permission,
                   enum: -> { Anthropic::Beta::Sessions::BetaManagedAgentsAgentEvaluatedPermission }

          # @!attribute evaluation
          #   The permission policy or earlier confirmation that produced
          #   `evaluated_permission`. Null when the read was denied before any policy applied.
          #
          #   @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAllow, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAsk, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAuto, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationPreviouslyConfirmed, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAskOnce, nil]
          required :evaluation,
                   union: -> { Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluation },
                   nil?: true

          # @!attribute mcp_server_name
          #   Name of the MCP server providing the skill.
          #
          #   @return [String]
          required :mcp_server_name, String

          # @!attribute path
          #   Path of the file to read, relative to the directory that contains `SKILL.md`.
          #   The file can be `SKILL.md` itself or a supporting file.
          #
          #   @return [String]
          required :path, String

          # @!attribute processed_at
          #   Timestamp when this event was processed.
          #
          #   @return [Time]
          required :processed_at, Time

          # @!attribute session_thread_id
          #   The subagent's thread, when this event was cross-posted to the primary thread's
          #   stream to ask for confirmation. Null on a thread's own events.
          #
          #   @return [String, nil]
          required :session_thread_id, String, nil?: true

          # @!attribute skill_description
          #   Skill description provided by the MCP server. This field is null if the server
          #   hasn't listed the skill.
          #
          #   @return [String, nil]
          required :skill_description, String, nil?: true

          # @!attribute skill_name
          #   Skill name provided by the MCP server. Multiple skills can have the same name.
          #   This field is null if the server hasn't listed the skill.
          #
          #   @return [String, nil]
          required :skill_name, String, nil?: true

          # @!attribute skill_uri
          #   URI of the skill's `SKILL.md`, which identifies the skill on its server.
          #
          #   @return [String]
          required :skill_uri, String

          # @!attribute skill_version
          #   Opaque value that changes when any file in the skill changes. The agent will
          #   only receive content from this version. This field is null if the version isn't
          #   known yet, such as when the MCP server hasn't listed the skill.
          #
          #   @return [String, nil]
          required :skill_version, String, nil?: true

          # @!attribute type
          #
          #   @return [Symbol, :"agent.mcp_skill_read"]
          required :type, const: :"agent.mcp_skill_read"

          # @!method initialize(id:, evaluated_permission:, evaluation:, mcp_server_name:, path:, processed_at:, session_thread_id:, skill_description:, skill_name:, skill_uri:, skill_version:, type: :"agent.mcp_skill_read")
          #   Event emitted when the agent asks to read one file of a skill from an MCP
          #   server.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadEvent} for
          #   more details.
          #
          #   @param id [String] Unique identifier for this event.
          #
          #   @param evaluated_permission [Symbol, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentEvaluatedPermission] The result of the permission check for this read.
          #
          #   @param evaluation [Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAllow, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAsk, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAuto, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationPreviouslyConfirmed, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAskOnce, nil] The permission policy or earlier confirmation that produced…
          #
          #   @param mcp_server_name [String] Name of the MCP server providing the skill.
          #
          #   @param path [String] Path of the file to read, relative to the directory that contains `SKILL.md`.
          #
          #   @param processed_at [Time] Timestamp when this event was processed.
          #
          #   @param session_thread_id [String, nil] The subagent's thread, when this event was cross-posted to the primary thread's…
          #
          #   @param skill_description [String, nil] Skill description provided by the MCP server.
          #
          #   @param skill_name [String, nil] Skill name provided by the MCP server. Multiple skills can have the same name.
          #
          #   @param skill_uri [String] URI of the skill's `SKILL.md`, which identifies the skill on its server.
          #
          #   @param skill_version [String, nil] Opaque value that changes when any file in the skill changes.
          #
          #   @param type [Symbol, :"agent.mcp_skill_read"]
        end
      end
    end
  end
end
