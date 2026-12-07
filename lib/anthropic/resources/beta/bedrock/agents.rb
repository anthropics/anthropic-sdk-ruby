# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Bedrock
        class BedrockAgents
          # @return [Anthropic::Resources::Beta::Bedrock::BedrockAgents::BedrockVersions]
          attr_reader :versions

          # Create Agent
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Bedrock::BedrockAgentCreateParams} for more details.
          #
          # @overload create(execution_identity:, model:, name:, description: nil, mcp_servers: nil, metadata: nil, multiagent: nil, skills: nil, system_: nil, tools: nil, betas: nil, request_options: {})
          #
          # @param execution_identity [Anthropic::Models::Beta::BetaManagedAgentsAWSRoleExecutionIdentityParams] Body param: The IAM role, in your account, that a session of this agent can take
          #
          # @param model [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams, String] Body param: Model identifier. Amazon Bedrock takes an inference profile ID, such
          #
          # @param name [String] Body param: Human-readable name for the agent.
          #
          # @param description [String, nil] Body param: Description of what the agent does.
          #
          # @param mcp_servers [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams>, nil] Body param: MCP servers this agent connects to. Maximum 20. Names must be unique
          #
          # @param metadata [Hash{Symbol=>String}] Body param: Arbitrary key-value metadata. Maximum 16 pairs, keys up to 64 chars,
          #
          # @param multiagent [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinatorParams, nil] Body param: Multiagent orchestration configuration. Amazon Bedrock supports only
          #
          # @param skills [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathSkillParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountSkillParams>, nil] Body param: Folders of skills available to the agent. Maximum 20. Null is treate
          #
          # @param system_ [String, nil] Body param: System prompt for the agent.
          #
          # @param tools [Array<Anthropic::Models::Beta::BetaManagedAgentsAgentToolset20260401Params, Anthropic::Models::Beta::BetaManagedAgentsMCPToolsetParams, Anthropic::Models::Beta::BetaManagedAgentsCustomToolParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolset20261030Params>, nil] Body param: Tool configurations available to the agent. Maximum 128. Null is tre
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockAgent]
          #
          # @see Anthropic::Models::Beta::Bedrock::BedrockAgentCreateParams
          def create(params)
            parsed, options = Anthropic::Beta::Bedrock::BedrockAgentCreateParams.dump_request(params)
            header_params = {betas: "anthropic-beta"}
            @client.request(
              qualifiers: {beta: "true", bedrock: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::AGENTS_CREATE,
              span_created_id: "gen_ai.agent.id",
              span_route: "/v1/agents",
              method: :post,
              path: "v1/agents",
              headers: parsed.slice(*header_params.keys).transform_keys(header_params),
              body: parsed.except(*header_params.keys),
              model: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgent,
              options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
            )
          end

          # Get Agent
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Bedrock::BedrockAgentRetrieveParams} for more details.
          #
          # @overload retrieve(agent_id, version: nil, betas: nil, request_options: {})
          #
          # @param agent_id [String] Path param: Unique identifier of the agent to retrieve.
          #
          # @param version [Integer] Query param: Agent version. Omit for the most recent version. Must be at least 1
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockAgent]
          #
          # @see Anthropic::Models::Beta::Bedrock::BedrockAgentRetrieveParams
          def retrieve(agent_id, params = {})
            query_params = [:version]
            parsed, options = Anthropic::Beta::Bedrock::BedrockAgentRetrieveParams.dump_request(
              params,
              :agent_id
            )
            query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
            @client.request(
              qualifiers: {beta: "true", bedrock: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::AGENTS_RETRIEVE,
              span_attributes: {"gen_ai.agent.id" => agent_id},
              span_route: "/v1/agents/{agent_id}",
              span_query: %w[version],
              method: :get,
              path: ["v1/agents/%1$s", agent_id],
              query: query,
              headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
              model: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgent,
              options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
            )
          end

          # Update Agent
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Bedrock::BedrockAgentUpdateParams} for more details.
          #
          # @overload update(agent_id, description: nil, mcp_servers: nil, metadata: nil, model: nil, multiagent: nil, name: nil, skills: nil, system_: nil, tools: nil, version: nil, betas: nil, request_options: {})
          #
          # @param agent_id [String] Path param: Unique identifier of the agent to update.
          #
          # @param description [String, nil] Body param: Description. Omit to preserve; send null to clear.
          #
          # @param mcp_servers [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServerParams>, nil] Body param: MCP servers. Full replacement. Omit to preserve; send empty array or
          #
          # @param metadata [Hash{Symbol=>String, nil}, nil] Body param: Changes to the metadata. Set a key to a string to add or replace it,
          #
          # @param model [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams, String] Body param: Model identifier. Amazon Bedrock takes an inference profile ID, such
          #
          # @param multiagent [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinatorParams, nil] Body param: Multiagent orchestration configuration. Amazon Bedrock supports only
          #
          # @param name [String] Body param: Human-readable name. Must be non-empty. Omit to preserve. Cannot be
          #
          # @param skills [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathSkillParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountSkillParams>, nil] Body param: Folders of skills. Full replacement. Omit to preserve; send empty ar
          #
          # @param system_ [String, nil] Body param: System prompt. Omit to preserve; send null to clear.
          #
          # @param tools [Array<Anthropic::Models::Beta::BetaManagedAgentsAgentToolset20260401Params, Anthropic::Models::Beta::BetaManagedAgentsMCPToolsetParams, Anthropic::Models::Beta::BetaManagedAgentsCustomToolParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsMemoryToolset20261030Params>, nil] Body param: Tool configurations available to the agent. Full replacement. Omit t
          #
          # @param version [Integer, nil] Body param: The agent's current version, used to prevent concurrent overwrites.
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockAgent]
          #
          # @see Anthropic::Models::Beta::Bedrock::BedrockAgentUpdateParams
          def update(agent_id, params = {})
            parsed, options = Anthropic::Beta::Bedrock::BedrockAgentUpdateParams.dump_request(
              params,
              :agent_id
            )
            header_params = {betas: "anthropic-beta"}
            @client.request(
              qualifiers: {beta: "true", bedrock: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::AGENTS_UPDATE,
              span_attributes: {"gen_ai.agent.id" => agent_id},
              span_route: "/v1/agents/{agent_id}",
              method: :post,
              path: ["v1/agents/%1$s", agent_id],
              headers: parsed.slice(*header_params.keys).transform_keys(header_params),
              body: parsed.except(*header_params.keys),
              model: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgent,
              options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
            )
          end

          # List Agents
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Bedrock::BedrockAgentListParams} for more details.
          #
          # @overload list(created_at_gte: nil, created_at_lte: nil, include_archived: nil, limit: nil, page: nil, betas: nil, request_options: {})
          #
          # @param created_at_gte [Time] Query param: Return agents created at or after this time (inclusive).
          #
          # @param created_at_lte [Time] Query param: Return agents created at or before this time (inclusive).
          #
          # @param include_archived [Boolean] Query param: Include archived agents in results. Defaults to false.
          #
          # @param limit [Integer] Query param: Maximum results per page. Default 20, maximum 100.
          #
          # @param page [String] Query param: Opaque pagination cursor from a previous response.
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockAgentListItem>]
          #
          # @see Anthropic::Models::Beta::Bedrock::BedrockAgentListParams
          def list(params = {})
            query_params = [:created_at_gte, :created_at_lte, :include_archived, :limit, :page]
            parsed, options = Anthropic::Beta::Bedrock::BedrockAgentListParams.dump_request(params)
            query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
            @client.request(
              qualifiers: {beta: "true", bedrock: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::AGENTS_LIST,
              span_route: "/v1/agents",
              span_query: %w[created_at[gte] created_at[lte] include_archived limit page],
              method: :get,
              path: "v1/agents",
              query: query.transform_keys(
                created_at_gte: "created_at[gte]",
                created_at_lte: "created_at[lte]"
              ),
              headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
              page: Anthropic::Internal::PageCursor,
              model: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentListItem,
              options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
            )
          end

          # Archive Agent
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Bedrock::BedrockAgentArchiveParams} for more details.
          #
          # @overload archive(agent_id, betas: nil, request_options: {})
          #
          # @param agent_id [String] Unique identifier of the agent to archive.
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockAgent]
          #
          # @see Anthropic::Models::Beta::Bedrock::BedrockAgentArchiveParams
          def archive(agent_id, params = {})
            parsed, options = Anthropic::Beta::Bedrock::BedrockAgentArchiveParams.dump_request(
              params,
              :agent_id
            )
            @client.request(
              qualifiers: {beta: "true", bedrock: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::AGENTS_ARCHIVE,
              span_attributes: {"gen_ai.agent.id" => agent_id},
              span_route: "/v1/agents/{agent_id}/archive",
              method: :post,
              path: ["v1/agents/%1$s/archive", agent_id],
              headers: parsed.transform_keys(betas: "anthropic-beta"),
              model: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgent,
              options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
            )
          end

          # @api private
          #
          # @param client [Anthropic::Client]
          def initialize(client:)
            @client = client
            @versions = Anthropic::Resources::Beta::Bedrock::BedrockAgents::BedrockVersions.new(client: client)
          end
        end
      end
    end
  end
end
