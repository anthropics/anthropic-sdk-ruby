# typed: strong

module Anthropic
  module Resources
    class Beta
      class Bedrock
        class BedrockAgents
          sig do
            returns(
              Anthropic::Resources::Beta::Bedrock::BedrockAgents::BedrockVersions
            )
          end
          attr_reader :versions

          # Create Agent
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
            ).returns(Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgent)
          end
          def create(
            # Body param: The IAM role, in your account, that a session of this agent can take
            # when its create-session request names no role (see the text of
            # `execution_identity` on create session), as an object:
            # `{"type": "aws_role", "role_arn": "<role ARN>"}`. This field is required: if a
            # create-agent request names no role, or an empty one, Amazon Bedrock refuses it
            # with a 400 error. The role cannot be set, changed or removed after the agent is
            # created: a different role needs a new agent. This field does not limit the roles
            # of the agent's sessions: a create-session request can name another role. It is
            # not the execution role of the session's sandbox. Only a caller that signs in as
            # an IAM role can send a role, so only such a caller can create an agent.
            execution_identity:,
            # Body param: Model identifier. Amazon Bedrock takes an inference profile ID, such
            # as `us.anthropic.claude-sonnet-5-5`. The prefix of the ID, such as `us.`, `eu.`
            # or `global.`, decides where the model runs. Amazon Bedrock refuses these with a
            # 400 error: a Claude model name (`claude-sonnet-5-5`), an ID with no geography
            # prefix (`anthropic.claude-sonnet-5-5`) and an inference profile ARN. Send the
            # inference profile ID as a string, or as `id` in an object.
            model:,
            # Body param: Human-readable name for the agent.
            name:,
            # Body param: Description of what the agent does.
            description: nil,
            # Body param: MCP servers this agent connects to. Maximum 20. Names must be unique
            # within the array. Every server must be referenced by an `mcp_toolset` in
            # `tools`; unreferenced servers are rejected. Null is treated as an empty array.
            mcp_servers: nil,
            # Body param: Arbitrary key-value metadata. Maximum 16 pairs, keys up to 64 chars,
            # values up to 512 chars.
            metadata: nil,
            # Body param: Multiagent orchestration configuration. Amazon Bedrock supports only
            # the `coordinator` type: a request with any other type fails with a 400 error.
            multiagent: nil,
            # Body param: Folders of skills available to the agent. Maximum 20. Null is
            # treated as an empty array.
            skills: nil,
            # Body param: System prompt for the agent.
            system_: nil,
            # Body param: Tool configurations available to the agent. Maximum 128. Null is
            # treated as an empty array. `web_fetch` and `web_search` are not supported on
            # Amazon Bedrock: a `configs` entry that names either fails with a 400 error.
            tools: nil,
            # Header param: This endpoint is in beta: requests must send
            # `managed-agents-2026-04-01` in this header.
            betas: nil,
            request_options: {}
          )
          end

          # Get Agent
          sig do
            params(
              agent_id: String,
              version: Integer,
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgent)
          end
          def retrieve(
            # Path param: Unique identifier of the agent to retrieve.
            agent_id,
            # Query param: Agent version. Omit for the most recent version. Must be at least 1
            # if specified.
            version: nil,
            # Header param: This endpoint is in beta: requests must send
            # `managed-agents-2026-04-01` in this header.
            betas: nil,
            request_options: {}
          )
          end

          # Update Agent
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
            ).returns(Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgent)
          end
          def update(
            # Path param: Unique identifier of the agent to update.
            agent_id,
            # Body param: Description. Omit to preserve; send null to clear.
            description: nil,
            # Body param: MCP servers. Full replacement. Omit to preserve; send empty array or
            # `null` to clear. Names must be unique. Maximum 20. Every server must be
            # referenced by an `mcp_toolset` in the agent's resulting `tools`; unreferenced
            # servers are rejected.
            mcp_servers: nil,
            # Body param: Changes to the metadata. Set a key to a string to add or replace it,
            # or to null to delete it. Omit this field to keep the metadata as it is. Do not
            # set the whole field to null. It does not clear the metadata: the service either
            # ignores the null or fails the request with a 400 error and saves nothing. To
            # clear the metadata, set each key to null. The stored metadata is limited to 16
            # keys (up to 64 characters each) with values up to 512 characters.
            metadata: nil,
            # Body param: Model identifier. Amazon Bedrock takes an inference profile ID, such
            # as `us.anthropic.claude-sonnet-5-5`. The prefix of the ID, such as `us.`, `eu.`
            # or `global.`, decides where the model runs. Amazon Bedrock refuses these with a
            # 400 error: a Claude model name (`claude-sonnet-5-5`), an ID with no geography
            # prefix (`anthropic.claude-sonnet-5-5`) and an inference profile ARN. Send the
            # inference profile ID as a string, or as `id` in an object. Full replacement.
            # Omit to preserve. Cannot be cleared.
            model: nil,
            # Body param: Multiagent orchestration configuration. Amazon Bedrock supports only
            # the `coordinator` type: a request with any other type fails with a 400 error.
            # Full replacement. Omit to preserve; send null to clear.
            multiagent: nil,
            # Body param: Human-readable name. Must be non-empty. Omit to preserve. Cannot be
            # cleared.
            name: nil,
            # Body param: Folders of skills. Full replacement. Omit to preserve; send empty
            # array or null to clear. Maximum 20.
            skills: nil,
            # Body param: System prompt. Omit to preserve; send null to clear.
            system_: nil,
            # Body param: Tool configurations available to the agent. Full replacement. Omit
            # to preserve; send empty array or null to clear. Maximum 128. `web_fetch` and
            # `web_search` are not supported on Amazon Bedrock: a `configs` entry that names
            # either fails with a 400 error.
            tools: nil,
            # Body param: The agent's current version, used to prevent concurrent overwrites.
            # Obtain this value from a create or retrieve response. Must be at least 1 if
            # specified. When supplied, the request fails if it does not match the server's
            # current version; omit, or send null, to apply the update unconditionally.
            version: nil,
            # Header param: This endpoint is in beta: requests must send
            # `managed-agents-2026-04-01` in this header.
            betas: nil,
            request_options: {}
          )
          end

          # List Agents
          sig do
            params(
              created_at_gte: Time,
              created_at_lte: Time,
              include_archived: T::Boolean,
              limit: Integer,
              page: String,
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(
              Anthropic::Internal::PageCursor[
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentListItem
              ]
            )
          end
          def list(
            # Query param: Return agents created at or after this time (inclusive).
            created_at_gte: nil,
            # Query param: Return agents created at or before this time (inclusive).
            created_at_lte: nil,
            # Query param: Include archived agents in results. Defaults to false.
            include_archived: nil,
            # Query param: Maximum results per page. Default 20, maximum 100.
            limit: nil,
            # Query param: Opaque pagination cursor from a previous response.
            page: nil,
            # Header param: This endpoint is in beta: requests must send
            # `managed-agents-2026-04-01` in this header.
            betas: nil,
            request_options: {}
          )
          end

          # Archive Agent
          sig do
            params(
              agent_id: String,
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgent)
          end
          def archive(
            # Unique identifier of the agent to archive.
            agent_id,
            # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            # header.
            betas: nil,
            request_options: {}
          )
          end

          # @api private
          sig { params(client: Anthropic::Client).returns(T.attached_class) }
          def self.new(client:)
          end
        end
      end
    end
  end
end
