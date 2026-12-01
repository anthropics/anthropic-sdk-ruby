# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockAgent < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgent,
                Anthropic::Internal::AnyHash
              )
            end

          # Unique identifier of the agent.
          sig { returns(String) }
          attr_accessor :id

          # When the agent was archived. Null if not archived.
          sig { returns(T.nilable(Time)) }
          attr_accessor :archived_at

          # When version 1 was created. The same on every version.
          sig { returns(Time) }
          attr_accessor :created_at

          # The caller that created the agent. The same on every version. Null when no
          # creator was recorded.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Variants
              )
            )
          end
          attr_accessor :created_by

          # Description of what the agent does. Null until set.
          sig { returns(T.nilable(String)) }
          attr_accessor :description

          # MCP servers the agent connects to.
          sig do
            returns(
              T::Array[
                Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServer
              ]
            )
          end
          attr_accessor :mcp_servers

          # Arbitrary key-value metadata.
          sig { returns(T::Hash[Symbol, String]) }
          attr_accessor :metadata

          # Model the agent uses.
          sig { returns(Anthropic::Beta::BetaManagedAgentsModelConfig) }
          attr_reader :model

          sig do
            params(
              model: Anthropic::Beta::BetaManagedAgentsModelConfig::OrHash
            ).void
          end
          attr_writer :model

          # Multiagent orchestration configuration. Null when the agent is single-threaded.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinator
              )
            )
          end
          attr_reader :multiagent

          sig do
            params(
              multiagent:
                T.nilable(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinator::OrHash
                )
            ).void
          end
          attr_writer :multiagent

          # Human-readable name of the agent.
          sig { returns(String) }
          attr_accessor :name

          # ARN of the agent itself, not of an IAM role. It never changes. Null for an agent
          # that was created without one.
          sig { returns(T.nilable(String)) }
          attr_accessor :resource_arn

          # Folders of skills available to the agent.
          sig do
            returns(
              T::Array[
                Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkill::Variants
              ]
            )
          end
          attr_accessor :skills

          # System prompt. Null until set.
          sig { returns(T.nilable(String)) }
          attr_accessor :system_

          # Tool configurations available to the agent, with every default filled in.
          sig do
            returns(
              T::Array[
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentTool::Variants
              ]
            )
          end
          attr_accessor :tools

          sig { returns(Symbol) }
          attr_accessor :type

          # When this version was written.
          sig { returns(Time) }
          attr_accessor :updated_at

          # The agent's current version. Starts at 1 and increments when an update changes
          # the agent.
          sig { returns(Integer) }
          attr_accessor :version

          # The IAM role that a session of this agent can take when its create-session
          # request names no role (see the text of `execution_identity` on create session),
          # as an object: `{"type": "aws_role", "role_arn": "<role ARN>"}`. It is set when
          # the agent is created and never changes, so every version returns the same value.
          # A different role needs a new agent. This field does not limit the roles of the
          # agent's sessions: a create-session request can name another role. It is not the
          # execution role of the session's sandbox. This field is null only for an agent
          # that was stored with no role, which no request can create.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentity
              )
            )
          end
          attr_reader :execution_identity

          sig do
            params(
              execution_identity:
                T.nilable(
                  Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentity::OrHash
                )
            ).void
          end
          attr_writer :execution_identity

          # A Managed Agents `agent` on Amazon Bedrock.
          sig do
            params(
              id: String,
              archived_at: T.nilable(Time),
              created_at: Time,
              created_by:
                T.nilable(
                  T.any(
                    Anthropic::Beta::Bedrock::BetaManagedAgentsPersonActor::OrHash,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsRoleActor::OrHash
                  )
                ),
              description: T.nilable(String),
              mcp_servers:
                T::Array[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServer::OrHash
                ],
              metadata: T::Hash[Symbol, String],
              model: Anthropic::Beta::BetaManagedAgentsModelConfig::OrHash,
              multiagent:
                T.nilable(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinator::OrHash
                ),
              name: String,
              resource_arn: T.nilable(String),
              skills:
                T::Array[
                  T.any(
                    Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathSkill::OrHash,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountSkill::OrHash
                  )
                ],
              system_: T.nilable(String),
              tools:
                T::Array[
                  T.any(
                    Anthropic::Beta::BetaManagedAgentsAgentToolset20260401::OrHash,
                    Anthropic::Beta::BetaManagedAgentsMCPToolset::OrHash,
                    Anthropic::Beta::BetaManagedAgentsCustomTool::OrHash,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolset20261030::OrHash
                  )
                ],
              updated_at: Time,
              version: Integer,
              execution_identity:
                T.nilable(
                  Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentity::OrHash
                ),
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Unique identifier of the agent.
            id:,
            # When the agent was archived. Null if not archived.
            archived_at:,
            # When version 1 was created. The same on every version.
            created_at:,
            # The caller that created the agent. The same on every version. Null when no
            # creator was recorded.
            created_by:,
            # Description of what the agent does. Null until set.
            description:,
            # MCP servers the agent connects to.
            mcp_servers:,
            # Arbitrary key-value metadata.
            metadata:,
            # Model the agent uses.
            model:,
            # Multiagent orchestration configuration. Null when the agent is single-threaded.
            multiagent:,
            # Human-readable name of the agent.
            name:,
            # ARN of the agent itself, not of an IAM role. It never changes. Null for an agent
            # that was created without one.
            resource_arn:,
            # Folders of skills available to the agent.
            skills:,
            # System prompt. Null until set.
            system_:,
            # Tool configurations available to the agent, with every default filled in.
            tools:,
            # When this version was written.
            updated_at:,
            # The agent's current version. Starts at 1 and increments when an update changes
            # the agent.
            version:,
            # The IAM role that a session of this agent can take when its create-session
            # request names no role (see the text of `execution_identity` on create session),
            # as an object: `{"type": "aws_role", "role_arn": "<role ARN>"}`. It is set when
            # the agent is created and never changes, so every version returns the same value.
            # A different role needs a new agent. This field does not limit the roles of the
            # agent's sessions: a create-session request can name another role. It is not the
            # execution role of the session's sandbox. This field is null only for an agent
            # that was stored with no role, which no request can create.
            execution_identity: nil,
            type: :agent
          )
          end

          sig do
            override.returns(
              {
                id: String,
                archived_at: T.nilable(Time),
                created_at: Time,
                created_by:
                  T.nilable(
                    Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Variants
                  ),
                description: T.nilable(String),
                mcp_servers:
                  T::Array[
                    Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServer
                  ],
                metadata: T::Hash[Symbol, String],
                model: Anthropic::Beta::BetaManagedAgentsModelConfig,
                multiagent:
                  T.nilable(
                    Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinator
                  ),
                name: String,
                resource_arn: T.nilable(String),
                skills:
                  T::Array[
                    Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkill::Variants
                  ],
                system_: T.nilable(String),
                tools:
                  T::Array[
                    Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentTool::Variants
                  ],
                type: Symbol,
                updated_at: Time,
                version: Integer,
                execution_identity:
                  T.nilable(
                    Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentity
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
