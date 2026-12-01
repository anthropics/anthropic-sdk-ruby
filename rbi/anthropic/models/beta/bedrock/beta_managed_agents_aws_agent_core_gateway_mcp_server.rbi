# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsAWSAgentCoreGatewayMCPServer < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServer,
                Anthropic::Internal::AnyHash
              )
            end

          # ARN of the gateway.
          sig { returns(String) }
          attr_accessor :gateway_arn

          # Unique name of this server, referenced by mcp_toolset configurations.
          sig { returns(String) }
          attr_accessor :name

          sig { returns(Symbol) }
          attr_accessor :type

          # MCP server connection through an Amazon Bedrock AgentCore gateway as returned in
          # API responses.
          sig do
            params(gateway_arn: String, name: String, type: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # ARN of the gateway.
            gateway_arn:,
            # Unique name of this server, referenced by mcp_toolset configurations.
            name:,
            type: :aws_agentcore_gateway
          )
          end

          sig do
            override.returns(
              { gateway_arn: String, name: String, type: Symbol }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
