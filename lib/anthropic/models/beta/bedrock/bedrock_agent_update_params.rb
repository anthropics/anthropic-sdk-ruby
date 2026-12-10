# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        # @see Anthropic::Resources::Beta::Bedrock::BedrockAgents#update
        class BedrockAgentUpdateParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          # @!attribute agent_id
          #   Unique identifier of the agent to update.
          #
          #   @return [String]
          required :agent_id, String

          # @!attribute description
          #   Description. Omit to preserve; send null to clear.
          #
          #   @return [String, nil]
          optional :description, String, nil?: true

          # @!attribute mcp_servers
          #   MCP servers. Full replacement. Omit to preserve; send empty array or `null` to
          #   clear. Names must be unique. Maximum 20. Every server must be referenced by an
          #   `mcp_toolset` in the agent's resulting `tools`; unreferenced servers are
          #   rejected.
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
          #   Changes to the metadata. Set a key to a string to add or replace it, or to null
          #   to delete it. Omit this field to keep the metadata as it is. Do not set the
          #   whole field to null. It does not clear the metadata: the service either ignores
          #   the null or fails the request with a 400 error and saves nothing. To clear the
          #   metadata, set each key to null. The stored metadata is limited to 16 keys (up to
          #   64 characters each) with values up to 512 characters.
          #
          #   @return [Hash{Symbol=>String, nil}, nil]
          optional :metadata, Anthropic::Internal::Type::HashOf[String, nil?: true], nil?: true

          # @!attribute model
          #   Model identifier. Amazon Bedrock takes an inference profile ID, such as
          #   `us.anthropic.claude-sonnet-5-5`. The prefix of the ID, such as `us.`, `eu.` or
          #   `global.`, decides where the model runs. Amazon Bedrock refuses these with a 400
          #   error: a Claude model name (`claude-sonnet-5-5`), an ID with no geography prefix
          #   (`anthropic.claude-sonnet-5-5`) and an inference profile ARN. Send the inference
          #   profile ID as a string, or as `id` in an object. Full replacement. Omit to
          #   preserve. Cannot be cleared.
          #
          #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams, String, nil]
          optional :model, union: -> { Anthropic::Beta::Bedrock::BedrockAgentUpdateParams::Model }

          # @!attribute multiagent
          #   Multiagent orchestration configuration. Amazon Bedrock supports only the
          #   `coordinator` type: a request with any other type fails with a 400 error. Full
          #   replacement. Omit to preserve; send null to clear.
          #
          #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinatorParams, nil]
          optional :multiagent,
                   -> { Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinatorParams },
                   nil?: true

          # @!attribute name
          #   Human-readable name. Must be non-empty. Omit to preserve. Cannot be cleared.
          #
          #   @return [String, nil]
          optional :name, String

          # @!attribute skills
          #   Folders of skills. Full replacement. Omit to preserve; send empty array or null
          #   to clear. Maximum 20.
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
          #   System prompt. Omit to preserve; send null to clear.
          #
          #   @return [String, nil]
          optional :system_, String, api_name: :system, nil?: true

          # @!attribute tools
          #   Tool configurations available to the agent. Full replacement. Omit to preserve;
          #   send empty array or null to clear. Maximum 128. `web_fetch` and `web_search` are
          #   not supported on Amazon Bedrock: a `configs` entry that names either fails with
          #   a 400 error.
          #
          #   @return [Array<Anthropic::Models::Beta::BetaManagedAgentsAgentToolset20260401Params, Anthropic::Models::Beta::BetaManagedAgentsMCPToolsetParams, Anthropic::Models::Beta::BetaManagedAgentsCustomToolParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolset20261030Params>, nil]
          optional :tools,
                   -> {
                     Anthropic::Internal::Type::ArrayOf[
                       union: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentToolParams
                     ]
                   },
                   nil?: true

          # @!attribute version
          #   The agent's current version, used to prevent concurrent overwrites. Obtain this
          #   value from a create or retrieve response. Must be at least 1 if specified. When
          #   supplied, the request fails if it does not match the server's current version;
          #   omit, or send null, to apply the update unconditionally.
          #
          #   @return [Integer, nil]
          optional :version, Integer, nil?: true

          # @!attribute betas
          #   This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          #   header.
          #
          #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
          optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

          # @!method initialize(agent_id:, description: nil, mcp_servers: nil, metadata: nil, model: nil, multiagent: nil, name: nil, skills: nil, system_: nil, tools: nil, version: nil, betas: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BedrockAgentUpdateParams} for more details.
          #
          #   @param agent_id [String] Unique identifier of the agent to update.
          #
          #   @param description [String, nil] Description. Omit to preserve; send null to clear.
          #
          #   @param mcp_servers [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams>, nil] MCP servers. Full replacement. Omit to preserve; send empty array or `null` to c
          #
          #   @param metadata [Hash{Symbol=>String, nil}, nil] Changes to the metadata. Set a key to a string to add or replace it, or to null
          #
          #   @param model [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams, String] Model identifier. Amazon Bedrock takes an inference profile ID, such as
          #
          #   @param multiagent [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinatorParams, nil] Multiagent orchestration configuration. Amazon Bedrock supports only the
          #
          #   @param name [String] Human-readable name. Must be non-empty. Omit to preserve. Cannot be cleared.
          #
          #   @param skills [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathSkillParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountSkillParams>, nil] Folders of skills. Full replacement. Omit to preserve; send empty array or null
          #
          #   @param system_ [String, nil] System prompt. Omit to preserve; send null to clear.
          #
          #   @param tools [Array<Anthropic::Models::Beta::BetaManagedAgentsAgentToolset20260401Params, Anthropic::Models::Beta::BetaManagedAgentsMCPToolsetParams, Anthropic::Models::Beta::BetaManagedAgentsCustomToolParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolset20261030Params>, nil] Tool configurations available to the agent. Full replacement. Omit to preserve;
          #
          #   @param version [Integer, nil] The agent's current version, used to prevent concurrent overwrites. Obtain this
          #
          #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          #
          #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]

          # Model identifier. Amazon Bedrock takes an inference profile ID, such as
          # `us.anthropic.claude-sonnet-5-5`. The prefix of the ID, such as `us.`, `eu.` or
          # `global.`, decides where the model runs. Amazon Bedrock refuses these with a 400
          # error: a Claude model name (`claude-sonnet-5-5`), an ID with no geography prefix
          # (`anthropic.claude-sonnet-5-5`) and an inference profile ARN. Send the inference
          # profile ID as a string, or as `id` in an object. Full replacement. Omit to
          # preserve. Cannot be cleared.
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
