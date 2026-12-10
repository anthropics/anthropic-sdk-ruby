# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        # @see Anthropic::Resources::Beta::Bedrock::BedrockAgents#create
        class BedrockAgentCreateParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          # @!attribute execution_identity
          #   The IAM role, in your account, that a session of this agent can take when its
          #   create-session request names no role (see the text of `execution_identity` on
          #   create session), as an object: `{"type": "aws_role", "role_arn": "<role ARN>"}`.
          #   This field is required: if a create-agent request names no role, or an empty
          #   one, Amazon Bedrock refuses it with a 400 error. The role cannot be set, changed
          #   or removed after the agent is created: a different role needs a new agent. This
          #   field does not limit the roles of the agent's sessions: a create-session request
          #   can name another role. It is not the execution role of the session's sandbox.
          #   Only a caller that signs in as an IAM role can send a role, so only such a
          #   caller can create an agent.
          #
          #   @return [Anthropic::Models::Beta::BetaManagedAgentsAWSRoleExecutionIdentityParams]
          required :execution_identity,
                   -> { Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentityParams }

          # @!attribute model
          #   Model identifier. Amazon Bedrock takes an inference profile ID, such as
          #   `us.anthropic.claude-sonnet-5-5`. The prefix of the ID, such as `us.`, `eu.` or
          #   `global.`, decides where the model runs. Amazon Bedrock refuses these with a 400
          #   error: a Claude model name (`claude-sonnet-5-5`), an ID with no geography prefix
          #   (`anthropic.claude-sonnet-5-5`) and an inference profile ARN. Send the inference
          #   profile ID as a string, or as `id` in an object.
          #
          #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams, String]
          required :model, union: -> { Anthropic::Beta::Bedrock::BedrockAgentCreateParams::Model }

          # @!attribute name
          #   Human-readable name for the agent.
          #
          #   @return [String]
          required :name, String

          # @!attribute description
          #   Description of what the agent does.
          #
          #   @return [String, nil]
          optional :description, String, nil?: true

          # @!attribute mcp_servers
          #   MCP servers this agent connects to. Maximum 20. Names must be unique within the
          #   array. Every server must be referenced by an `mcp_toolset` in `tools`;
          #   unreferenced servers are rejected. Null is treated as an empty array.
          #
          #   @return [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams>, nil]
          optional :mcp_servers,
                   -> {
                     Anthropic::Internal::Type::ArrayOf[
                       Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams
                     ]
                   },
                   nil?: true

          # @!attribute metadata
          #   Arbitrary key-value metadata. Maximum 16 pairs, keys up to 64 chars, values up
          #   to 512 chars.
          #
          #   @return [Hash{Symbol=>String}, nil]
          optional :metadata, Anthropic::Internal::Type::HashOf[String]

          # @!attribute multiagent
          #   Multiagent orchestration configuration. Amazon Bedrock supports only the
          #   `coordinator` type: a request with any other type fails with a 400 error.
          #
          #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinatorParams, nil]
          optional :multiagent,
                   -> { Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinatorParams },
                   nil?: true

          # @!attribute skills
          #   Folders of skills available to the agent. Maximum 20. Null is treated as an
          #   empty array.
          #
          #   @return [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathSkillParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountSkillParams>, nil]
          optional :skills,
                   -> {
                     Anthropic::Internal::Type::ArrayOf[
                       union: Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkillParams
                     ]
                   },
                   nil?: true

          # @!attribute system_
          #   System prompt for the agent.
          #
          #   @return [String, nil]
          optional :system_, String, api_name: :system, nil?: true

          # @!attribute tools
          #   Tool configurations available to the agent. Maximum 128. Null is treated as an
          #   empty array. `web_fetch` and `web_search` are not supported on Amazon Bedrock: a
          #   `configs` entry that names either fails with a 400 error.
          #
          #   @return [Array<Anthropic::Models::Beta::BetaManagedAgentsAgentToolset20260401Params, Anthropic::Models::Beta::BetaManagedAgentsMCPToolsetParams, Anthropic::Models::Beta::BetaManagedAgentsCustomToolParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolset20261030Params>, nil]
          optional :tools,
                   -> {
                     Anthropic::Internal::Type::ArrayOf[
                       union: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentToolParams
                     ]
                   },
                   nil?: true

          # @!attribute betas
          #   This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          #   header.
          #
          #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
          optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

          # @!method initialize(execution_identity:, model:, name:, description: nil, mcp_servers: nil, metadata: nil, multiagent: nil, skills: nil, system_: nil, tools: nil, betas: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BedrockAgentCreateParams} for more details.
          #
          #   @param execution_identity [Anthropic::Models::Beta::BetaManagedAgentsAWSRoleExecutionIdentityParams] The IAM role, in your account, that a session of this agent can take when its cr
          #
          #   @param model [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams, String] Model identifier. Amazon Bedrock takes an inference profile ID, such as
          #
          #   @param name [String] Human-readable name for the agent.
          #
          #   @param description [String, nil] Description of what the agent does.
          #
          #   @param mcp_servers [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams>, nil] MCP servers this agent connects to. Maximum 20. Names must be unique within the
          #
          #   @param metadata [Hash{Symbol=>String}] Arbitrary key-value metadata. Maximum 16 pairs, keys up to 64 chars, values up t
          #
          #   @param multiagent [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinatorParams, nil] Multiagent orchestration configuration. Amazon Bedrock supports only the
          #
          #   @param skills [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathSkillParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountSkillParams>, nil] Folders of skills available to the agent. Maximum 20. Null is treated as an empt
          #
          #   @param system_ [String, nil] System prompt for the agent.
          #
          #   @param tools [Array<Anthropic::Models::Beta::BetaManagedAgentsAgentToolset20260401Params, Anthropic::Models::Beta::BetaManagedAgentsMCPToolsetParams, Anthropic::Models::Beta::BetaManagedAgentsCustomToolParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolset20261030Params>, nil] Tool configurations available to the agent. Maximum 128. Null is treated as an e
          #
          #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          #
          #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]

          # Model identifier. Amazon Bedrock takes an inference profile ID, such as
          # `us.anthropic.claude-sonnet-5-5`. The prefix of the ID, such as `us.`, `eu.` or
          # `global.`, decides where the model runs. Amazon Bedrock refuses these with a 400
          # error: a Claude model name (`claude-sonnet-5-5`), an ID with no geography prefix
          # (`anthropic.claude-sonnet-5-5`) and an inference profile ARN. Send the inference
          # profile ID as a string, or as `id` in an object.
          module Model
            extend Anthropic::Internal::Type::Union

            # An object that defines additional configuration control over model use
            variant -> { Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams }

            variant String

            # @!method self.variants
            #   @return [Array(Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams, String)]
          end
        end
      end
    end
  end
end
