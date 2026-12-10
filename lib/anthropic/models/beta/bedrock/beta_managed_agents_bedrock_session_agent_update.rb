# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockSessionAgentUpdate < Anthropic::Internal::Type::BaseModel
          # @!attribute mcp_servers
          #   Replacement MCP server list. Full replacement: the provided array becomes the
          #   new value. Send an empty array or null to clear; omit to preserve.
          #
          #   @return [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams>, nil]
          optional :mcp_servers,
                   -> {
                     Anthropic::Internal::Type::ArrayOf[
                       Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams
                     ]
                   },
                   nil?: true

          # @!attribute tools
          #   Replacement tool list. Full replacement: the provided array becomes the new
          #   value. Send an empty array or null to clear; omit to preserve. `web_fetch` and
          #   `web_search` are not supported on Amazon Bedrock: a `configs` entry that names
          #   either fails with a 400 error.
          #
          #   @return [Array<Anthropic::Models::Beta::BetaManagedAgentsAgentToolset20260401Params, Anthropic::Models::Beta::BetaManagedAgentsMCPToolsetParams, Anthropic::Models::Beta::BetaManagedAgentsCustomToolParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolset20261030Params>, nil]
          optional :tools,
                   -> {
                     Anthropic::Internal::Type::ArrayOf[
                       union: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentToolParams
                     ]
                   },
                   nil?: true

          # @!method initialize(mcp_servers: nil, tools: nil)
          #   Mid-session agent configuration update. Only `tools` and `mcp_servers` are
          #   updatable. Full replacement: the provided array becomes the new value. To
          #   preserve existing entries, GET the session, modify the array, and POST it back.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgentUpdate}
          #   for more details.
          #
          #   @param mcp_servers [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams>, nil] Replacement MCP server list. Full replacement: the provided array becomes the ne
          #
          #   @param tools [Array<Anthropic::Models::Beta::BetaManagedAgentsAgentToolset20260401Params, Anthropic::Models::Beta::BetaManagedAgentsMCPToolsetParams, Anthropic::Models::Beta::BetaManagedAgentsCustomToolParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolset20261030Params>, nil] Replacement tool list. Full replacement: the provided array becomes the new valu
        end
      end
    end
  end
end
