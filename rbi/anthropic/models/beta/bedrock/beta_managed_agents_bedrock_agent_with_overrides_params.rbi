# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockAgentWithOverridesParams < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentWithOverridesParams,
                Anthropic::Internal::AnyHash
              )
            end

          # The `agent` ID.
          sig { returns(String) }
          attr_accessor :id

          sig { returns(Symbol) }
          attr_accessor :type

          # Replacement MCP server list. Full replacement: the provided array becomes the
          # MCP servers. Send an empty array or null to clear; omit to preserve the agent's
          # servers. Maximum 20.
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

          # Replacement model. Amazon Bedrock takes an inference profile ID, such as
          # `us.anthropic.claude-sonnet-5-5`. The prefix of the ID, such as `us.`, `eu.` or
          # `global.`, decides where the model runs. Amazon Bedrock refuses these with a 400
          # error: a Claude model name (`claude-sonnet-5-5`), an ID with no geography prefix
          # (`anthropic.claude-sonnet-5-5`) and an inference profile ARN. Send the inference
          # profile ID as a string, or as `id` in an object. Omit to use the agent's model.
          sig do
            returns(
              T.nilable(
                T.any(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams,
                  String
                )
              )
            )
          end
          attr_reader :model

          sig do
            params(
              model:
                T.any(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams::OrHash,
                  String
                )
            ).void
          end
          attr_writer :model

          # Replacement list of skills folders. Full replacement: the provided array becomes
          # the skills. Send an empty array or null to clear; omit to preserve the agent's
          # skills. Maximum 20.
          sig do
            returns(
              T.nilable(
                T::Array[
                  T.any(
                    Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathSkillParams,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountSkillParams
                  )
                ]
              )
            )
          end
          attr_accessor :skills

          # Replacement system prompt. Up to 100,000 characters. Set to null to clear the
          # agent's system prompt; omit to preserve it.
          sig { returns(T.nilable(String)) }
          attr_accessor :system_

          # Replacement tool list. Full replacement: the provided array becomes the tool
          # configuration. Send an empty array or null to clear; omit to preserve the
          # agent's tools. Maximum 128. `web_fetch` and `web_search` are not supported on
          # Amazon Bedrock: a `configs` entry that names either fails with a 400 error.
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

          # The specific `agent` version to use. Omit, or send null, to use the latest
          # version.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :version

          # Reference to an `agent` plus optional configuration overrides. Each provided
          # field replaces the agent's value for this session; the agent resource is
          # unchanged.
          sig do
            params(
              id: String,
              mcp_servers:
                T.nilable(
                  T::Array[
                    Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams::OrHash
                  ]
                ),
              model:
                T.any(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams::OrHash,
                  String
                ),
              skills:
                T.nilable(
                  T::Array[
                    T.any(
                      Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathSkillParams::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountSkillParams::OrHash
                    )
                  ]
                ),
              system_: T.nilable(String),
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
                ),
              version: T.nilable(Integer),
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The `agent` ID.
            id:,
            # Replacement MCP server list. Full replacement: the provided array becomes the
            # MCP servers. Send an empty array or null to clear; omit to preserve the agent's
            # servers. Maximum 20.
            mcp_servers: nil,
            # Replacement model. Amazon Bedrock takes an inference profile ID, such as
            # `us.anthropic.claude-sonnet-5-5`. The prefix of the ID, such as `us.`, `eu.` or
            # `global.`, decides where the model runs. Amazon Bedrock refuses these with a 400
            # error: a Claude model name (`claude-sonnet-5-5`), an ID with no geography prefix
            # (`anthropic.claude-sonnet-5-5`) and an inference profile ARN. Send the inference
            # profile ID as a string, or as `id` in an object. Omit to use the agent's model.
            model: nil,
            # Replacement list of skills folders. Full replacement: the provided array becomes
            # the skills. Send an empty array or null to clear; omit to preserve the agent's
            # skills. Maximum 20.
            skills: nil,
            # Replacement system prompt. Up to 100,000 characters. Set to null to clear the
            # agent's system prompt; omit to preserve it.
            system_: nil,
            # Replacement tool list. Full replacement: the provided array becomes the tool
            # configuration. Send an empty array or null to clear; omit to preserve the
            # agent's tools. Maximum 128. `web_fetch` and `web_search` are not supported on
            # Amazon Bedrock: a `configs` entry that names either fails with a 400 error.
            tools: nil,
            # The specific `agent` version to use. Omit, or send null, to use the latest
            # version.
            version: nil,
            type: :agent_with_overrides
          )
          end

          sig do
            override.returns(
              {
                id: String,
                type: Symbol,
                mcp_servers:
                  T.nilable(
                    T::Array[
                      Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams
                    ]
                  ),
                model:
                  T.any(
                    Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams,
                    String
                  ),
                skills:
                  T.nilable(
                    T::Array[
                      T.any(
                        Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathSkillParams,
                        Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountSkillParams
                      )
                    ]
                  ),
                system_: T.nilable(String),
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
                  ),
                version: T.nilable(Integer)
              }
            )
          end
          def to_hash
          end

          # Replacement model. Amazon Bedrock takes an inference profile ID, such as
          # `us.anthropic.claude-sonnet-5-5`. The prefix of the ID, such as `us.`, `eu.` or
          # `global.`, decides where the model runs. Amazon Bedrock refuses these with a 400
          # error: a Claude model name (`claude-sonnet-5-5`), an ID with no geography prefix
          # (`anthropic.claude-sonnet-5-5`) and an inference profile ARN. Send the inference
          # profile ID as a string, or as `id` in an object. Omit to use the agent's model.
          module Model
            extend Anthropic::Internal::Type::Union

            Variants =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams,
                  String
                )
              end

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentWithOverridesParams::Model::Variants
                ]
              )
            end
            def self.variants
            end
          end
        end
      end
    end
  end
end
