# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BedrockAgentUpdateParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BedrockAgentUpdateParams,
                Anthropic::Internal::AnyHash
              )
            end

          # Unique identifier of the agent to update.
          sig { returns(String) }
          attr_accessor :agent_id

          # Description. Omit to preserve; send null to clear.
          sig { returns(T.nilable(String)) }
          attr_accessor :description

          # MCP servers. Full replacement. Omit to preserve; send empty array or `null` to
          # clear. Names must be unique. Maximum 20. Every server must be referenced by an
          # `mcp_toolset` in the agent's resulting `tools`; unreferenced servers are
          # rejected.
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

          # Changes to the metadata. Set a key to a string to add or replace it, or to null
          # to delete it. Omit this field to keep the metadata as it is. Do not set the
          # whole field to null. It does not clear the metadata: the service either ignores
          # the null or fails the request with a 400 error and saves nothing. To clear the
          # metadata, set each key to null. The stored metadata is limited to 16 keys (up to
          # 64 characters each) with values up to 512 characters.
          sig { returns(T.nilable(T::Hash[Symbol, T.nilable(String)])) }
          attr_accessor :metadata

          # Model identifier. Amazon Bedrock takes an inference profile ID, such as
          # `us.anthropic.claude-sonnet-5-5`. The prefix of the ID, such as `us.`, `eu.` or
          # `global.`, decides where the model runs. Amazon Bedrock refuses these with a 400
          # error: a Claude model name (`claude-sonnet-5-5`), an ID with no geography prefix
          # (`anthropic.claude-sonnet-5-5`) and an inference profile ARN. Send the inference
          # profile ID as a string, or as `id` in an object. Full replacement. Omit to
          # preserve. Cannot be cleared.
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

          # Multiagent orchestration configuration. Amazon Bedrock supports only the
          # `coordinator` type: a request with any other type fails with a 400 error. Full
          # replacement. Omit to preserve; send null to clear.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinatorParams
              )
            )
          end
          attr_reader :multiagent

          sig do
            params(
              multiagent:
                T.nilable(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinatorParams::OrHash
                )
            ).void
          end
          attr_writer :multiagent

          # Human-readable name. Must be non-empty. Omit to preserve. Cannot be cleared.
          sig { returns(T.nilable(String)) }
          attr_reader :name

          sig { params(name: String).void }
          attr_writer :name

          # Folders of skills. Full replacement. Omit to preserve; send empty array or null
          # to clear. Maximum 20.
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

          # System prompt. Omit to preserve; send null to clear.
          sig { returns(T.nilable(String)) }
          attr_accessor :system_

          # Tool configurations available to the agent. Full replacement. Omit to preserve;
          # send empty array or null to clear. Maximum 128. `web_fetch` and `web_search` are
          # not supported on Amazon Bedrock: a `configs` entry that names either fails with
          # a 400 error.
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

          # The agent's current version, used to prevent concurrent overwrites. Obtain this
          # value from a create or retrieve response. Must be at least 1 if specified. When
          # supplied, the request fails if it does not match the server's current version;
          # omit, or send null, to apply the update unconditionally.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :version

          # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          # header.
          sig do
            returns(
              T.nilable(
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
              )
            )
          end
          attr_reader :betas

          sig do
            params(
              betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
            ).void
          end
          attr_writer :betas

          sig do
            params(
              agent_id: String,
              description: T.nilable(String),
              mcp_servers:
                T.nilable(
                  T::Array[
                    Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams::OrHash
                  ]
                ),
              metadata: T.nilable(T::Hash[Symbol, T.nilable(String)]),
              model:
                T.any(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams::OrHash,
                  String
                ),
              multiagent:
                T.nilable(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinatorParams::OrHash
                ),
              name: String,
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
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # Unique identifier of the agent to update.
            agent_id:,
            # Description. Omit to preserve; send null to clear.
            description: nil,
            # MCP servers. Full replacement. Omit to preserve; send empty array or `null` to
            # clear. Names must be unique. Maximum 20. Every server must be referenced by an
            # `mcp_toolset` in the agent's resulting `tools`; unreferenced servers are
            # rejected.
            mcp_servers: nil,
            # Changes to the metadata. Set a key to a string to add or replace it, or to null
            # to delete it. Omit this field to keep the metadata as it is. Do not set the
            # whole field to null. It does not clear the metadata: the service either ignores
            # the null or fails the request with a 400 error and saves nothing. To clear the
            # metadata, set each key to null. The stored metadata is limited to 16 keys (up to
            # 64 characters each) with values up to 512 characters.
            metadata: nil,
            # Model identifier. Amazon Bedrock takes an inference profile ID, such as
            # `us.anthropic.claude-sonnet-5-5`. The prefix of the ID, such as `us.`, `eu.` or
            # `global.`, decides where the model runs. Amazon Bedrock refuses these with a 400
            # error: a Claude model name (`claude-sonnet-5-5`), an ID with no geography prefix
            # (`anthropic.claude-sonnet-5-5`) and an inference profile ARN. Send the inference
            # profile ID as a string, or as `id` in an object. Full replacement. Omit to
            # preserve. Cannot be cleared.
            model: nil,
            # Multiagent orchestration configuration. Amazon Bedrock supports only the
            # `coordinator` type: a request with any other type fails with a 400 error. Full
            # replacement. Omit to preserve; send null to clear.
            multiagent: nil,
            # Human-readable name. Must be non-empty. Omit to preserve. Cannot be cleared.
            name: nil,
            # Folders of skills. Full replacement. Omit to preserve; send empty array or null
            # to clear. Maximum 20.
            skills: nil,
            # System prompt. Omit to preserve; send null to clear.
            system_: nil,
            # Tool configurations available to the agent. Full replacement. Omit to preserve;
            # send empty array or null to clear. Maximum 128. `web_fetch` and `web_search` are
            # not supported on Amazon Bedrock: a `configs` entry that names either fails with
            # a 400 error.
            tools: nil,
            # The agent's current version, used to prevent concurrent overwrites. Obtain this
            # value from a create or retrieve response. Must be at least 1 if specified. When
            # supplied, the request fails if it does not match the server's current version;
            # omit, or send null, to apply the update unconditionally.
            version: nil,
            # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            # header.
            betas: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                agent_id: String,
                description: T.nilable(String),
                mcp_servers:
                  T.nilable(
                    T::Array[
                      Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams
                    ]
                  ),
                metadata: T.nilable(T::Hash[Symbol, T.nilable(String)]),
                model:
                  T.any(
                    Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams,
                    String
                  ),
                multiagent:
                  T.nilable(
                    Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinatorParams
                  ),
                name: String,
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
                version: T.nilable(Integer),
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions
              }
            )
          end
          def to_hash
          end

          # Model identifier. Amazon Bedrock takes an inference profile ID, such as
          # `us.anthropic.claude-sonnet-5-5`. The prefix of the ID, such as `us.`, `eu.` or
          # `global.`, decides where the model runs. Amazon Bedrock refuses these with a 400
          # error: a Claude model name (`claude-sonnet-5-5`), an ID with no geography prefix
          # (`anthropic.claude-sonnet-5-5`) and an inference profile ARN. Send the inference
          # profile ID as a string, or as `id` in an object. Full replacement. Omit to
          # preserve. Cannot be cleared.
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
                  Anthropic::Beta::Bedrock::BedrockAgentUpdateParams::Model::Variants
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
