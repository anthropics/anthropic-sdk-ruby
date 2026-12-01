# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockSessionAgentUpdate < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgentUpdate,
                Anthropic::Internal::AnyHash
              )
            end

          # Replacement MCP server list. Full replacement: the provided array becomes the
          # new value. Send an empty array or null to clear; omit to preserve.
          sig do
            returns(
              T.nilable(
                T::Array[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams
                ]
              )
            )
          end
          attr_accessor :mcp_servers

          # Replacement tool list. Full replacement: the provided array becomes the new
          # value. Send an empty array or null to clear; omit to preserve. `web_fetch` and
          # `web_search` are not supported on Amazon Bedrock: a `configs` entry that names
          # either fails with a 400 error.
          sig do
            returns(
              T.nilable(
                T::Array[
                  T.any(
                    Anthropic::Beta::BetaManagedAgentsAgentToolset20260401Params,
                    Anthropic::Beta::BetaManagedAgentsMCPToolsetParams,
                    Anthropic::Beta::BetaManagedAgentsCustomToolParams,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolset20261030Params
                  )
                ]
              )
            )
          end
          attr_accessor :tools

          # Mid-session agent configuration update. Only `tools` and `mcp_servers` are
          # updatable. Full replacement: the provided array becomes the new value. To
          # preserve existing entries, GET the session, modify the array, and POST it back.
          sig do
            params(
              mcp_servers:
                T.nilable(
                  T::Array[
                    Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams::OrHash
                  ]
                ),
              tools:
                T.nilable(
                  T::Array[
                    T.any(
                      Anthropic::Beta::BetaManagedAgentsAgentToolset20260401Params::OrHash,
                      Anthropic::Beta::BetaManagedAgentsMCPToolsetParams::OrHash,
                      Anthropic::Beta::BetaManagedAgentsCustomToolParams::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolset20261030Params::OrHash
                    )
                  ]
                )
            ).returns(T.attached_class)
          end
          def self.new(
            # Replacement MCP server list. Full replacement: the provided array becomes the
            # new value. Send an empty array or null to clear; omit to preserve.
            mcp_servers: nil,
            # Replacement tool list. Full replacement: the provided array becomes the new
            # value. Send an empty array or null to clear; omit to preserve. `web_fetch` and
            # `web_search` are not supported on Amazon Bedrock: a `configs` entry that names
            # either fails with a 400 error.
            tools: nil
          )
          end

          sig do
            override.returns(
              {
                mcp_servers:
                  T.nilable(
                    T::Array[
                      Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams
                    ]
                  ),
                tools:
                  T.nilable(
                    T::Array[
                      T.any(
                        Anthropic::Beta::BetaManagedAgentsAgentToolset20260401Params,
                        Anthropic::Beta::BetaManagedAgentsMCPToolsetParams,
                        Anthropic::Beta::BetaManagedAgentsCustomToolParams,
                        Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolset20261030Params
                      )
                    ]
                  )
              }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
