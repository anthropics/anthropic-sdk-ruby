# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockSessionThreadAgent < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   Unique identifier of the agent.
          #
          #   @return [String]
          required :id, String

          # @!attribute description
          #   Description of what the agent does. Null if unset.
          #
          #   @return [String, nil]
          required :description, String, nil?: true

          # @!attribute mcp_servers
          #   MCP servers the agent connects to.
          #
          #   @return [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServer>]
          required :mcp_servers,
                   -> {
                     Anthropic::Internal::Type::ArrayOf[
                       Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServer
                     ]
                   }

          # @!attribute model
          #   Model the agent uses.
          #
          #   @return [Anthropic::Models::Beta::BetaManagedAgentsModelConfig]
          required :model, -> { Anthropic::Beta::BetaManagedAgentsModelConfig }

          # @!attribute name
          #   Human-readable name of the agent.
          #
          #   @return [String]
          required :name, String

          # @!attribute skills
          #   Folders of skills available to the agent, with `{session_id}` filled in.
          #
          #   @return [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathSkill, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountSkill>]
          required :skills,
                   -> {
                     Anthropic::Internal::Type::ArrayOf[
                       union: Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkill
                     ]
                   }

          # @!attribute system_
          #   System prompt. Null if unset.
          #
          #   @return [String, nil]
          required :system_, String, api_name: :system, nil?: true

          # @!attribute tools
          #   Tool configurations available to the agent.
          #
          #   @return [Array<Anthropic::Models::Beta::BetaManagedAgentsAgentToolset20260401, Anthropic::Models::Beta::BetaManagedAgentsMCPToolset, Anthropic::Models::Beta::BetaManagedAgentsCustomTool, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolset20261030>]
          required :tools,
                   -> {
                     Anthropic::Internal::Type::ArrayOf[
                       union: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentTool
                     ]
                   }

          # @!attribute type
          #
          #   @return [Symbol, :agent]
          required :type, const: :agent

          # @!attribute version
          #   Version of the agent the snapshot was taken from.
          #
          #   @return [Integer]
          required :version, Integer

          # @!method initialize(id:, description:, mcp_servers:, model:, name:, skills:, system_:, tools:, version:, type: :agent)
          #   Resolved `agent` definition for a single `session_thread` on Amazon Bedrock.
          #   Snapshot of the agent at thread creation time. The multiagent roster is not
          #   repeated here; read it from the session's `agent`.
          #
          #   @param id [String] Unique identifier of the agent.
          #
          #   @param description [String, nil] Description of what the agent does. Null if unset.
          #
          #   @param mcp_servers [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServer>] MCP servers the agent connects to.
          #
          #   @param model [Anthropic::Models::Beta::BetaManagedAgentsModelConfig] Model the agent uses.
          #
          #   @param name [String] Human-readable name of the agent.
          #
          #   @param skills [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathSkill, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountSkill>] Folders of skills available to the agent, with `{session_id}` filled in.
          #
          #   @param system_ [String, nil] System prompt. Null if unset.
          #
          #   @param tools [Array<Anthropic::Models::Beta::BetaManagedAgentsAgentToolset20260401, Anthropic::Models::Beta::BetaManagedAgentsMCPToolset, Anthropic::Models::Beta::BetaManagedAgentsCustomTool, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolset20261030>] Tool configurations available to the agent.
          #
          #   @param version [Integer] Version of the agent the snapshot was taken from.
          #
          #   @param type [Symbol, :agent]
        end
      end
    end
  end
end
