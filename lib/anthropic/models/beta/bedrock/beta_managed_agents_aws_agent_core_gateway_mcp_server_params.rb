# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams < Anthropic::Internal::Type::BaseModel
          # @!attribute gateway_arn
          #   ARN of the gateway. Each server of an agent names a different gateway.
          #
          #   @return [String]
          required :gateway_arn, String

          # @!attribute name
          #   Unique name for this server, referenced by mcp_toolset configurations. 1-255
          #   characters.
          #
          #   @return [String]
          required :name, String

          # @!attribute type
          #
          #   @return [Symbol, :aws_agentcore_gateway]
          required :type, const: :aws_agentcore_gateway

          # @!method initialize(gateway_arn:, name:, type: :aws_agentcore_gateway)
          #   MCP server connection through an Amazon Bedrock AgentCore gateway.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams}
          #   for more details.
          #
          #   @param gateway_arn [String] ARN of the gateway. Each server of an agent names a different gateway.
          #
          #   @param name [String] Unique name for this server, referenced by mcp_toolset configurations. 1-255 cha
          #
          #   @param type [Symbol, :aws_agentcore_gateway]
        end
      end
    end
  end
end
