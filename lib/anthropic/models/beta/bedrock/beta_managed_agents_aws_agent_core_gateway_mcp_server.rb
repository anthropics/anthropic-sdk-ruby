# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsAWSAgentCoreGatewayMCPServer < Anthropic::Internal::Type::BaseModel
          # @!attribute gateway_arn
          #   ARN of the gateway.
          #
          #   @return [String]
          required :gateway_arn, String

          # @!attribute name
          #   Unique name of this server, referenced by mcp_toolset configurations.
          #
          #   @return [String]
          required :name, String

          # @!attribute type
          #
          #   @return [Symbol, :aws_agentcore_gateway]
          required :type, const: :aws_agentcore_gateway

          # @!method initialize(gateway_arn:, name:, type: :aws_agentcore_gateway)
          #   MCP server connection through an Amazon Bedrock AgentCore gateway as returned in
          #   API responses.
          #
          #   @param gateway_arn [String] ARN of the gateway.
          #
          #   @param name [String] Unique name of this server, referenced by mcp_toolset configurations.
          #
          #   @param type [Symbol, :aws_agentcore_gateway]
        end
      end
    end
  end
end
