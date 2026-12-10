# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockAgentWithOverridesParams < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   The `agent` ID.
          #
          #   @return [String]
          required :id, String

          # @!attribute type
          #
          #   @return [Symbol, :agent_with_overrides]
          required :type, const: :agent_with_overrides

          # @!attribute mcp_servers
          #   Replacement MCP server list. Full replacement: the provided array becomes the
          #   MCP servers. Send an empty array or null to clear; omit to preserve the agent's
          #   servers. Maximum 20.
          #
          #   @return [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams>, nil]
          optional :mcp_servers,
                   -> {
                     Anthropic::Internal::Type::ArrayOf[
                       Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams
                     ]
                   },
                   nil?: true

          # @!attribute model
          #   Replacement model. Amazon Bedrock takes an inference profile ID, such as
          #   `us.anthropic.claude-sonnet-5-5`. The prefix of the ID, such as `us.`, `eu.` or
          #   `global.`, decides where the model runs. Amazon Bedrock refuses these with a 400
          #   error: a Claude model name (`claude-sonnet-5-5`), an ID with no geography prefix
          #   (`anthropic.claude-sonnet-5-5`) and an inference profile ARN. Send the inference
          #   profile ID as a string, or as `id` in an object. Omit to use the agent's model.
          #
          #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams, String, nil]
          optional :model,
                   union: -> {
                     Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentWithOverridesParams::Model
                   }

          # @!attribute skills
          #   Replacement list of skills folders. Full replacement: the provided array becomes
          #   the skills. Send an empty array or null to clear; omit to preserve the agent's
          #   skills. Maximum 20.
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
          #   Replacement system prompt. Up to 100,000 characters. Set to null to clear the
          #   agent's system prompt; omit to preserve it.
          #
          #   @return [String, nil]
          optional :system_, String, api_name: :system, nil?: true

          # @!attribute tools
          #   Replacement tool list. Full replacement: the provided array becomes the tool
          #   configuration. Send an empty array or null to clear; omit to preserve the
          #   agent's tools. Maximum 128. `web_fetch` and `web_search` are not supported on
          #   Amazon Bedrock: a `configs` entry that names either fails with a 400 error.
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
          #   The specific `agent` version to use. Omit, or send null, to use the latest
          #   version.
          #
          #   @return [Integer, nil]
          optional :version, Integer, nil?: true

          # @!method initialize(id:, mcp_servers: nil, model: nil, skills: nil, system_: nil, tools: nil, version: nil, type: :agent_with_overrides)
          #   Reference to an `agent` plus optional configuration overrides. Each provided
          #   field replaces the agent's value for this session; the agent resource is
          #   unchanged.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockAgentWithOverridesParams}
          #   for more details.
          #
          #   @param id [String] The `agent` ID.
          #
          #   @param mcp_servers [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams>, nil] Replacement MCP server list. Full replacement: the provided array becomes the MC
          #
          #   @param model [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams, String] Replacement model. Amazon Bedrock takes an inference profile ID, such as
          #
          #   @param skills [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathSkillParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountSkillParams>, nil] Replacement list of skills folders. Full replacement: the provided array becomes
          #
          #   @param system_ [String, nil] Replacement system prompt. Up to 100,000 characters. Set to null to clear the ag
          #
          #   @param tools [Array<Anthropic::Models::Beta::BetaManagedAgentsAgentToolset20260401Params, Anthropic::Models::Beta::BetaManagedAgentsMCPToolsetParams, Anthropic::Models::Beta::BetaManagedAgentsCustomToolParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolset20261030Params>, nil] Replacement tool list. Full replacement: the provided array becomes the tool con
          #
          #   @param version [Integer, nil] The specific `agent` version to use. Omit, or send null, to use the latest versi
          #
          #   @param type [Symbol, :agent_with_overrides]

          # Replacement model. Amazon Bedrock takes an inference profile ID, such as
          # `us.anthropic.claude-sonnet-5-5`. The prefix of the ID, such as `us.`, `eu.` or
          # `global.`, decides where the model runs. Amazon Bedrock refuses these with a 400
          # error: a Claude model name (`claude-sonnet-5-5`), an ID with no geography prefix
          # (`anthropic.claude-sonnet-5-5`) and an inference profile ARN. Send the inference
          # profile ID as a string, or as `id` in an object. Omit to use the agent's model.
          #
          # @see Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockAgentWithOverridesParams#model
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
