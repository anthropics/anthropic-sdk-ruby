# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BedrockAgentCreateParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BedrockAgentCreateParams,
                Anthropic::Internal::AnyHash
              )
            end

          # The IAM role, in your account, that a session of this agent can take when its
          # create-session request names no role (see the text of `execution_identity` on
          # create session), as an object: `{"type": "aws_role", "role_arn": "<role ARN>"}`.
          # This field is required: if a create-agent request names no role, or an empty
          # one, Amazon Bedrock refuses it with a 400 error. The role cannot be set, changed
          # or removed after the agent is created: a different role needs a new agent. This
          # field does not limit the roles of the agent's sessions: a create-session request
          # can name another role. It is not the execution role of the session's sandbox.
          # Only a caller that signs in as an IAM role can send a role, so only such a
          # caller can create an agent.
          sig do
            returns(
              Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentityParams
            )
          end
          attr_reader :execution_identity

          sig do
            params(
              execution_identity:
                Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentityParams::OrHash
            ).void
          end
          attr_writer :execution_identity

          # Model identifier. Amazon Bedrock takes an inference profile ID, such as
          # `us.anthropic.claude-sonnet-5-5`. The prefix of the ID, such as `us.`, `eu.` or
          # `global.`, decides where the model runs. Amazon Bedrock refuses these with a 400
          # error: a Claude model name (`claude-sonnet-5-5`), an ID with no geography prefix
          # (`anthropic.claude-sonnet-5-5`) and an inference profile ARN. Send the inference
          # profile ID as a string, or as `id` in an object.
          sig do
            returns(
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams,
                String
              )
            )
          end
          attr_accessor :model

          # Human-readable name for the agent.
          sig { returns(String) }
          attr_accessor :name

          # Description of what the agent does.
          sig { returns(T.nilable(String)) }
          attr_accessor :description

          # MCP servers this agent connects to. Maximum 20. Names must be unique within the
          # array. Every server must be referenced by an `mcp_toolset` in `tools`;
          # unreferenced servers are rejected. Null is treated as an empty array.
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

          # Arbitrary key-value metadata. Maximum 16 pairs, keys up to 64 chars, values up
          # to 512 chars.
          sig { returns(T.nilable(T::Hash[Symbol, String])) }
          attr_reader :metadata

          sig { params(metadata: T::Hash[Symbol, String]).void }
          attr_writer :metadata

          # Multiagent orchestration configuration. Amazon Bedrock supports only the
          # `coordinator` type: a request with any other type fails with a 400 error.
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

          # Folders of skills available to the agent. Maximum 20. Null is treated as an
          # empty array.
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

          # System prompt for the agent.
          sig { returns(T.nilable(String)) }
          attr_accessor :system_

          # Tool configurations available to the agent. Maximum 128. Null is treated as an
          # empty array. `web_fetch` and `web_search` are not supported on Amazon Bedrock: a
          # `configs` entry that names either fails with a 400 error.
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
              execution_identity:
                Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentityParams::OrHash,
              model:
                T.any(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams::OrHash,
                  String
                ),
              name: String,
              description: T.nilable(String),
              mcp_servers:
                T.nilable(
                  T::Array[
                    Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams::OrHash
                  ]
                ),
              metadata: T::Hash[Symbol, String],
              multiagent:
                T.nilable(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinatorParams::OrHash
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
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # The IAM role, in your account, that a session of this agent can take when its
            # create-session request names no role (see the text of `execution_identity` on
            # create session), as an object: `{"type": "aws_role", "role_arn": "<role ARN>"}`.
            # This field is required: if a create-agent request names no role, or an empty
            # one, Amazon Bedrock refuses it with a 400 error. The role cannot be set, changed
            # or removed after the agent is created: a different role needs a new agent. This
            # field does not limit the roles of the agent's sessions: a create-session request
            # can name another role. It is not the execution role of the session's sandbox.
            # Only a caller that signs in as an IAM role can send a role, so only such a
            # caller can create an agent.
            execution_identity:,
            # Model identifier. Amazon Bedrock takes an inference profile ID, such as
            # `us.anthropic.claude-sonnet-5-5`. The prefix of the ID, such as `us.`, `eu.` or
            # `global.`, decides where the model runs. Amazon Bedrock refuses these with a 400
            # error: a Claude model name (`claude-sonnet-5-5`), an ID with no geography prefix
            # (`anthropic.claude-sonnet-5-5`) and an inference profile ARN. Send the inference
            # profile ID as a string, or as `id` in an object.
            model:,
            # Human-readable name for the agent.
            name:,
            # Description of what the agent does.
            description: nil,
            # MCP servers this agent connects to. Maximum 20. Names must be unique within the
            # array. Every server must be referenced by an `mcp_toolset` in `tools`;
            # unreferenced servers are rejected. Null is treated as an empty array.
            mcp_servers: nil,
            # Arbitrary key-value metadata. Maximum 16 pairs, keys up to 64 chars, values up
            # to 512 chars.
            metadata: nil,
            # Multiagent orchestration configuration. Amazon Bedrock supports only the
            # `coordinator` type: a request with any other type fails with a 400 error.
            multiagent: nil,
            # Folders of skills available to the agent. Maximum 20. Null is treated as an
            # empty array.
            skills: nil,
            # System prompt for the agent.
            system_: nil,
            # Tool configurations available to the agent. Maximum 128. Null is treated as an
            # empty array. `web_fetch` and `web_search` are not supported on Amazon Bedrock: a
            # `configs` entry that names either fails with a 400 error.
            tools: nil,
            # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            # header.
            betas: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                execution_identity:
                  Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentityParams,
                model:
                  T.any(
                    Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams,
                    String
                  ),
                name: String,
                description: T.nilable(String),
                mcp_servers:
                  T.nilable(
                    T::Array[
                      Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams
                    ]
                  ),
                metadata: T::Hash[Symbol, String],
                multiagent:
                  T.nilable(
                    Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinatorParams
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
          # profile ID as a string, or as `id` in an object.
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
                  Anthropic::Beta::Bedrock::BedrockAgentCreateParams::Model::Variants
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
