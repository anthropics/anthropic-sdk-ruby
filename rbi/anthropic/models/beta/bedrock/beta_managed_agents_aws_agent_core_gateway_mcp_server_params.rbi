# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams,
                Anthropic::Internal::AnyHash
              )
            end

          # ARN of the gateway. Each server of an agent names a different gateway.
          sig { returns(String) }
          attr_accessor :gateway_arn

          # Unique name for this server, referenced by mcp_toolset configurations. 1-255
          # characters.
          sig { returns(String) }
          attr_accessor :name

          sig { returns(Symbol) }
          attr_accessor :type

          # MCP server connection through an Amazon Bedrock AgentCore gateway.
          sig do
            params(gateway_arn: String, name: String, type: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # ARN of the gateway. Each server of an agent names a different gateway.
            gateway_arn:,
            # Unique name for this server, referenced by mcp_toolset configurations. 1-255
            # characters.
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
