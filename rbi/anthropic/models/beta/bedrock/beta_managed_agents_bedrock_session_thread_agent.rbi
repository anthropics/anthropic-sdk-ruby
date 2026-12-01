# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockSessionThreadAgent < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionThreadAgent,
                Anthropic::Internal::AnyHash
              )
            end

          # Unique identifier of the agent.
          sig { returns(String) }
          attr_accessor :id

          # Description of what the agent does. Null if unset.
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

          # Model the agent uses.
          sig { returns(Anthropic::Beta::BetaManagedAgentsModelConfig) }
          attr_reader :model

          sig do
            params(
              model: Anthropic::Beta::BetaManagedAgentsModelConfig::OrHash
            ).void
          end
          attr_writer :model

          # Human-readable name of the agent.
          sig { returns(String) }
          attr_accessor :name

          # Folders of skills available to the agent, with `{session_id}` filled in.
          sig do
            returns(
              T::Array[
                Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkill::Variants
              ]
            )
          end
          attr_accessor :skills

          # System prompt. Null if unset.
          sig { returns(T.nilable(String)) }
          attr_accessor :system_

          # Tool configurations available to the agent.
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

          # Version of the agent the snapshot was taken from.
          sig { returns(Integer) }
          attr_accessor :version

          # Resolved `agent` definition for a single `session_thread` on Amazon Bedrock.
          # Snapshot of the agent at thread creation time. The multiagent roster is not
          # repeated here; read it from the session's `agent`.
          sig do
            params(
              id: String,
              description: T.nilable(String),
              mcp_servers:
                T::Array[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServer::OrHash
                ],
              model: Anthropic::Beta::BetaManagedAgentsModelConfig::OrHash,
              name: String,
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
              version: Integer,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Unique identifier of the agent.
            id:,
            # Description of what the agent does. Null if unset.
            description:,
            # MCP servers the agent connects to.
            mcp_servers:,
            # Model the agent uses.
            model:,
            # Human-readable name of the agent.
            name:,
            # Folders of skills available to the agent, with `{session_id}` filled in.
            skills:,
            # System prompt. Null if unset.
            system_:,
            # Tool configurations available to the agent.
            tools:,
            # Version of the agent the snapshot was taken from.
            version:,
            type: :agent
          )
          end

          sig do
            override.returns(
              {
                id: String,
                description: T.nilable(String),
                mcp_servers:
                  T::Array[
                    Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServer
                  ],
                model: Anthropic::Beta::BetaManagedAgentsModelConfig,
                name: String,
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
                version: Integer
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
