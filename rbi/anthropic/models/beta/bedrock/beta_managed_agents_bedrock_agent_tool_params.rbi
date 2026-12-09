# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        # Union type for tool configurations in the tools array of an agent on Amazon
        # Bedrock.
        #
        # Amazon Bedrock does not support the `web_fetch` and `web_search` tools, so
        # `agent_toolset_20260401` holds only `bash`, `read`, `write`, `edit`, `glob` and
        # `grep`. A request fails with a 400 error if a `configs` entry of an
        # `agent_toolset_20260401` tool names `web_fetch` or `web_search`, even with
        # `enabled: false`.
        module BetaManagedAgentsBedrockAgentToolParams
          extend Anthropic::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Anthropic::Beta::BetaManagedAgentsAgentToolset20260401Params,
                Anthropic::Beta::BetaManagedAgentsMCPToolsetParams,
                Anthropic::Beta::BetaManagedAgentsCustomToolParams,
                Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolset20261030Params
              )
            end

          module Type
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentToolParams::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AGENT_TOOLSET_20260401 =
              T.let(
                :agent_toolset_20260401,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentToolParams::Type::TaggedSymbol
              )
            MCP_TOOLSET =
              T.let(
                :mcp_toolset,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentToolParams::Type::TaggedSymbol
              )
            CUSTOM =
              T.let(
                :custom,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentToolParams::Type::TaggedSymbol
              )
            MEMORY_TOOLSET_20261030 =
              T.let(
                :memory_toolset_20261030,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentToolParams::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentToolParams::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentToolParams::Variants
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
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentToolParams::Type::OrSymbol,
              configs:
                T.any(
                  T::Array[
                    T.any(
                      Anthropic::Beta::BetaManagedAgentsBashToolConfigParams::OrHash,
                      Anthropic::Beta::BetaManagedAgentsEditToolConfigParams::OrHash,
                      Anthropic::Beta::BetaManagedAgentsReadToolConfigParams::OrHash,
                      Anthropic::Beta::BetaManagedAgentsWriteToolConfigParams::OrHash,
                      Anthropic::Beta::BetaManagedAgentsGlobToolConfigParams::OrHash,
                      Anthropic::Beta::BetaManagedAgentsGrepToolConfigParams::OrHash,
                      Anthropic::Beta::BetaManagedAgentsWebFetchToolConfigParams::OrHash,
                      Anthropic::Beta::BetaManagedAgentsWebSearchToolConfigParams::OrHash
                    )
                  ],
                  T::Array[
                    Anthropic::Beta::BetaManagedAgentsMCPToolConfigParams::OrHash
                  ],
                  T.nilable(
                    T::Array[
                      Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfigParams::OrHash
                    ]
                  )
                ),
              default_config:
                T.any(
                  T.nilable(
                    Anthropic::Beta::BetaManagedAgentsAgentToolsetDefaultConfigParams::OrHash
                  ),
                  T.nilable(
                    Anthropic::Beta::BetaManagedAgentsMCPToolsetDefaultConfigParams::OrHash
                  )
                ),
              mcp_server_name: String,
              description: String,
              input_schema:
                Anthropic::Beta::BetaManagedAgentsCustomToolInputSchema::OrHash,
              name: String,
              permission_policy:
                T.nilable(
                  T.any(
                    Anthropic::Beta::BetaManagedAgentsAlwaysAllowPolicy::OrHash,
                    Anthropic::Beta::BetaManagedAgentsAlwaysAskPolicy::OrHash,
                    Anthropic::Beta::BetaManagedAgentsAutoPolicy::OrHash
                  )
                )
            ).returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentToolParams::Variants
            )
          end
          def self.new(
            type:,
            # Per-tool configuration overrides.
            configs: nil,
            # Default configuration applied to all tools in this set.
            default_config: nil,
            # Name of the MCP server. Must match a server name from the mcp_servers array.
            # 1-255 characters.
            mcp_server_name: nil,
            # Description of what the tool does, shown to the agent to help it decide when to
            # use the tool.
            description: nil,
            # JSON Schema defining the expected input parameters for the tool.
            input_schema: nil,
            # Unique name for the tool. 1-128 characters; letters, digits, underscores, and
            # hyphens.
            name: nil,
            # Permission policy for this tool, evaluated by the server for each call. The
            # decision is in `evaluated_permission` on the call's `agent.custom_tool_use`
            # event. On allow the client runs the tool and sends `user.custom_tool_result`. On
            # ask the client first answers with `user.tool_confirmation` naming the event id
            # and, if it allowed the call, runs the tool and sends `user.custom_tool_result`
            # for the same id. On deny the client does not run the tool: the server closes the
            # call with an error result itself, any result the client sends for that id has no
            # effect, and the agent continues. Defaults to always_allow.
            permission_policy: nil
          )
          end
        end
      end
    end
  end
end
