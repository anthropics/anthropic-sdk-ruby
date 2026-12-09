# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        # Union type for tool configurations returned in API responses on Amazon Bedrock.
        module BetaManagedAgentsBedrockAgentTool
          extend Anthropic::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Anthropic::Beta::BetaManagedAgentsAgentToolset20260401,
                Anthropic::Beta::BetaManagedAgentsMCPToolset,
                Anthropic::Beta::BetaManagedAgentsCustomTool,
                Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolset20261030
              )
            end

          module Type
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentTool::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AGENT_TOOLSET_20260401 =
              T.let(
                :agent_toolset_20260401,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentTool::Type::TaggedSymbol
              )
            MCP_TOOLSET =
              T.let(
                :mcp_toolset,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentTool::Type::TaggedSymbol
              )
            CUSTOM =
              T.let(
                :custom,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentTool::Type::TaggedSymbol
              )
            MEMORY_TOOLSET_20261030 =
              T.let(
                :memory_toolset_20261030,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentTool::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentTool::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentTool::Variants
              ]
            )
          end
          def self.variants
          end

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          sig do
            params(
              type:
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentTool::Type::OrSymbol,
              configs:
                T.any(
                  T::Array[
                    T.any(
                      Anthropic::Beta::BetaManagedAgentsBashToolConfig::OrHash,
                      Anthropic::Beta::BetaManagedAgentsEditToolConfig::OrHash,
                      Anthropic::Beta::BetaManagedAgentsReadToolConfig::OrHash,
                      Anthropic::Beta::BetaManagedAgentsWriteToolConfig::OrHash,
                      Anthropic::Beta::BetaManagedAgentsGlobToolConfig::OrHash,
                      Anthropic::Beta::BetaManagedAgentsGrepToolConfig::OrHash,
                      Anthropic::Beta::BetaManagedAgentsWebFetchToolConfig::OrHash,
                      Anthropic::Beta::BetaManagedAgentsWebSearchToolConfig::OrHash
                    )
                  ],
                  T::Array[
                    Anthropic::Beta::BetaManagedAgentsMCPToolConfig::OrHash
                  ],
                  T::Array[
                    Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfig::OrHash
                  ]
                ),
              default_config:
                T.any(
                  Anthropic::Beta::BetaManagedAgentsAgentToolsetDefaultConfig::OrHash,
                  Anthropic::Beta::BetaManagedAgentsMCPToolsetDefaultConfig::OrHash
                ),
              mcp_server_name: String,
              description: String,
              input_schema:
                Anthropic::Beta::BetaManagedAgentsCustomToolInputSchema::OrHash,
              name: String,
              permission_policy:
                T.any(
                  Anthropic::Beta::BetaManagedAgentsAlwaysAllowPolicy::OrHash,
                  Anthropic::Beta::BetaManagedAgentsAlwaysAskPolicy::OrHash,
                  Anthropic::Beta::BetaManagedAgentsAutoPolicy::OrHash
                )
            ).returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentTool::Variants
            )
          end
          def self.new(
            type:,
            # The entries the request sent, in its order. Empty if it sent none.
            configs: nil,
            # Resolved default configuration for agent tools.
            default_config: nil,
            mcp_server_name: nil,
            description: nil,
            # JSON Schema for custom tool input parameters.
            input_schema: nil,
            name: nil,
            # Permission policy for this tool. Can be absent when none was set, which means
            # always_allow.
            permission_policy: nil
          )
          end
        end
      end
    end
  end
end
