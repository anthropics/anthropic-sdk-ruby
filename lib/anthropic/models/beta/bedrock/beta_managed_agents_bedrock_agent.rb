# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        # @see Anthropic::Resources::Beta::Bedrock::BedrockAgents#create
        class BetaManagedAgentsBedrockAgent < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   Unique identifier of the agent.
          #
          #   @return [String]
          required :id, String

          # @!attribute archived_at
          #   When the agent was archived. Null if not archived.
          #
          #   @return [Time, nil]
          required :archived_at, Time, nil?: true

          # @!attribute created_at
          #   When version 1 was created. The same on every version.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute created_by
          #   The caller that created the agent. The same on every version. Null when no
          #   creator was recorded.
          #
          #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil]
          required :created_by,
                   union: -> { Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity },
                   nil?: true

          # @!attribute description
          #   Description of what the agent does. Null until set.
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

          # @!attribute metadata
          #   Arbitrary key-value metadata.
          #
          #   @return [Hash{Symbol=>String}]
          required :metadata, Anthropic::Internal::Type::HashOf[String]

          # @!attribute model
          #   Model the agent uses.
          #
          #   @return [Anthropic::Models::Beta::BetaManagedAgentsModelConfig]
          required :model, -> { Anthropic::Beta::BetaManagedAgentsModelConfig }

          # @!attribute multiagent
          #   Multiagent orchestration configuration. Null when the agent is single-threaded.
          #
          #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinator, nil]
          required :multiagent,
                   -> { Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinator },
                   nil?: true

          # @!attribute name
          #   Human-readable name of the agent.
          #
          #   @return [String]
          required :name, String

          # @!attribute resource_arn
          #   ARN of the agent itself, not of an IAM role. It never changes. Null for an agent
          #   that was created without one.
          #
          #   @return [String, nil]
          required :resource_arn, String, nil?: true

          # @!attribute skills
          #   Folders of skills available to the agent.
          #
          #   @return [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathSkill, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountSkill>]
          required :skills,
                   -> {
                     Anthropic::Internal::Type::ArrayOf[
                       union: Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkill
                     ]
                   }

          # @!attribute system_
          #   System prompt. Null until set.
          #
          #   @return [String, nil]
          required :system_, String, api_name: :system, nil?: true

          # @!attribute tools
          #   Tool configurations available to the agent, with every default filled in.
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

          # @!attribute updated_at
          #   When this version was written.
          #
          #   @return [Time]
          required :updated_at, Time

          # @!attribute version
          #   The agent's current version. Starts at 1 and increments when an update changes
          #   the agent.
          #
          #   @return [Integer]
          required :version, Integer

          # @!attribute execution_identity
          #   The IAM role that a session of this agent can take when its create-session
          #   request names no role (see the text of `execution_identity` on create session),
          #   as an object: `{"type": "aws_role", "role_arn": "<role ARN>"}`. This field does
          #   not limit the roles of the agent's sessions: a create-session request can name
          #   another role. It is not the execution role of the session's sandbox. This field
          #   is null only for an agent that was stored with no role, which no request can
          #   create.
          #
          #   @return [Anthropic::Models::Beta::BetaManagedAgentsAWSRoleExecutionIdentity, nil]
          optional :execution_identity,
                   -> { Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentity },
                   nil?: true

          # @!method initialize(id:, archived_at:, created_at:, created_by:, description:, mcp_servers:, metadata:, model:, multiagent:, name:, resource_arn:, skills:, system_:, tools:, updated_at:, version:, execution_identity: nil, type: :agent)
          #   A Managed Agents `agent` on Amazon Bedrock.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockAgent} for more
          #   details.
          #
          #   @param id [String] Unique identifier of the agent.
          #
          #   @param archived_at [Time, nil] When the agent was archived. Null if not archived.
          #
          #   @param created_at [Time] When version 1 was created. The same on every version.
          #
          #   @param created_by [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil] The caller that created the agent. The same on every version.
          #
          #   @param description [String, nil] Description of what the agent does. Null until set.
          #
          #   @param mcp_servers [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServer>] MCP servers the agent connects to.
          #
          #   @param metadata [Hash{Symbol=>String}] Arbitrary key-value metadata.
          #
          #   @param model [Anthropic::Models::Beta::BetaManagedAgentsModelConfig] Model the agent uses.
          #
          #   @param multiagent [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinator, nil] Multiagent orchestration configuration. Null when the agent is single-threaded.
          #
          #   @param name [String] Human-readable name of the agent.
          #
          #   @param resource_arn [String, nil] ARN of the agent itself, not of an IAM role. It never changes.
          #
          #   @param skills [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathSkill, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountSkill>] Folders of skills available to the agent.
          #
          #   @param system_ [String, nil] System prompt. Null until set.
          #
          #   @param tools [Array<Anthropic::Models::Beta::BetaManagedAgentsAgentToolset20260401, Anthropic::Models::Beta::BetaManagedAgentsMCPToolset, Anthropic::Models::Beta::BetaManagedAgentsCustomTool, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolset20261030>] Tool configurations available to the agent, with every default filled in.
          #
          #   @param updated_at [Time] When this version was written.
          #
          #   @param version [Integer] The agent's current version.
          #
          #   @param execution_identity [Anthropic::Models::Beta::BetaManagedAgentsAWSRoleExecutionIdentity, nil] The IAM role that a session of this agent can take when its create-session…
          #
          #   @param type [Symbol, :agent]
        end
      end
    end
  end
end
