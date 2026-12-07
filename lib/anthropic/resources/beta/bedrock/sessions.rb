# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Bedrock
        class BedrockSessions
          # @return [Anthropic::Resources::Beta::Bedrock::BedrockSessions::BedrockEvents]
          attr_reader :events

          # @return [Anthropic::Resources::Beta::Bedrock::BedrockSessions::BedrockThreads]
          attr_reader :threads

          # Creates a session. In a session that has an `s3_mount` or `s3_object` resource,
          # `initial_events` start the sandbox, and the request does not wait for it: if the
          # sandbox does not start, the session is still created. In such a session,
          # `session.error` events report a failed mount or copy, or a `working_directory`
          # that cannot be created, and can report other causes. Messages the session
          # accepted in `initial_events` are kept if the sandbox does not start, so do not
          # send them again. In a session with no S3 resource and no S3 skills folder, a
          # request with `initial_events` can wait for the sandbox and fail if it does not
          # start.
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Bedrock::BedrockSessionCreateParams} for more details.
          #
          # @overload create(agent:, environment_id:, budget: nil, execution_identity: nil, initial_events: nil, metadata: nil, resources: nil, role_arn: nil, title: nil, working_directory: nil, betas: nil, request_options: {})
          #
          # @param agent [Anthropic::Models::Beta::BetaManagedAgentsAgentParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockAgentWithOverridesParams, String] Body param: Agent identifier. Accepts the `agent` ID string, which pins the late
          #
          # @param environment_id [String] Body param: ARN of the sandbox where the session's built-in tools run. Up to 204
          #
          # @param budget [Anthropic::Models::Beta::BetaManagedAgentsBudgetLimit] Body param: Enforced spend ceiling for the session. Omit to create an uncapped s
          #
          # @param execution_identity [Anthropic::Models::Beta::BetaManagedAgentsAWSRoleExecutionIdentityParams] Body param: The IAM role that the session runs as, in your account, as an object
          #
          # @param initial_events [Array<Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEventParams>, nil] Body param: Initial events to send to the `session` at creation, processed in or
          #
          # @param metadata [Hash{Symbol=>String}] Body param: Arbitrary key-value metadata attached to the session. Maximum 16 pai
          #
          # @param resources [Array<Anthropic::Models::Beta::BetaManagedAgentsMemoryStoreResourceParam, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3ObjectResourceParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathResourceParams>, nil] Body param: Resources for the session's sandbox. Maximum 8 `memory_store` entrie
          #
          # @param role_arn [String] Body param: IAM role the session runs as, in your account. Up to 2048 characters
          #
          # @param title [String, nil] Body param: Human-readable session title.
          #
          # @param working_directory [String, nil] Body param: Absolute path in the sandbox where the session's built-in tools star
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSession]
          #
          # @see Anthropic::Models::Beta::Bedrock::BedrockSessionCreateParams
          def create(params)
            parsed, options = Anthropic::Beta::Bedrock::BedrockSessionCreateParams.dump_request(params)
            header_params = {betas: "anthropic-beta"}
            @client.request(
              qualifiers: {beta: "true", bedrock: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::SESSIONS_CREATE,
              span_created_id: "anthropic.session.id",
              span_route: "/v1/sessions",
              method: :post,
              path: "v1/sessions",
              headers: parsed.slice(*header_params.keys).transform_keys(header_params),
              body: parsed.except(*header_params.keys),
              model: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession,
              options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
            )
          end

          # Get Session
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Bedrock::BedrockSessionRetrieveParams} for more
          # details.
          #
          # @overload retrieve(session_id, betas: nil, request_options: {})
          #
          # @param session_id [String] Unique identifier of the session to retrieve.
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSession]
          #
          # @see Anthropic::Models::Beta::Bedrock::BedrockSessionRetrieveParams
          def retrieve(session_id, params = {})
            parsed, options =
              Anthropic::Beta::Bedrock::BedrockSessionRetrieveParams.dump_request(params, :session_id)
            @client.request(
              qualifiers: {beta: "true", bedrock: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::SESSIONS_RETRIEVE,
              span_attributes: {"anthropic.session.id" => session_id},
              span_route: "/v1/sessions/{session_id}",
              method: :get,
              path: ["v1/sessions/%1$s", session_id],
              headers: parsed.transform_keys(betas: "anthropic-beta"),
              model: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession,
              options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
            )
          end

          # Update Session
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Bedrock::BedrockSessionUpdateParams} for more details.
          #
          # @overload update(session_id, agent: nil, budget: nil, metadata: nil, title: nil, betas: nil, request_options: {})
          #
          # @param session_id [String] Path param: Unique identifier of the session to update.
          #
          # @param agent [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgentUpdate, nil] Body param: Agent configuration update. Only `tools` and `mcp_servers` are updat
          #
          # @param budget [Anthropic::Models::Beta::BetaManagedAgentsBudgetLimit, nil] Body param: Enforced spend ceiling for the session. Set an object to replace the
          #
          # @param metadata [Hash{Symbol=>String, nil}, nil] Body param: Changes to the metadata. Set a key to a string to add or replace it,
          #
          # @param title [String, nil] Body param: Human-readable session title.
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSession]
          #
          # @see Anthropic::Models::Beta::Bedrock::BedrockSessionUpdateParams
          def update(session_id, params = {})
            parsed, options = Anthropic::Beta::Bedrock::BedrockSessionUpdateParams.dump_request(
              params,
              :session_id
            )
            header_params = {betas: "anthropic-beta"}
            @client.request(
              qualifiers: {beta: "true", bedrock: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::SESSIONS_UPDATE,
              span_attributes: {"anthropic.session.id" => session_id},
              span_route: "/v1/sessions/{session_id}",
              method: :post,
              path: ["v1/sessions/%1$s", session_id],
              headers: parsed.slice(*header_params.keys).transform_keys(header_params),
              body: parsed.except(*header_params.keys),
              model: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession,
              options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
            )
          end

          # List Sessions
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Bedrock::BedrockSessionListParams} for more details.
          #
          # @overload list(agent_id: nil, agent_version: nil, created_at_gt: nil, created_at_gte: nil, created_at_lt: nil, created_at_lte: nil, created_by_me: nil, include_archived: nil, limit: nil, memory_store_id: nil, order: nil, page: nil, statuses: nil, betas: nil, request_options: {})
          #
          # @param agent_id [String] Query param: Filter sessions created with this agent ID.
          #
          # @param agent_version [Integer] Query param: Filter by agent version. Only applies when `agent_id` is also set.
          #
          # @param created_at_gt [Time] Query param: Return sessions created after this time (exclusive).
          #
          # @param created_at_gte [Time] Query param: Return sessions created at or after this time (inclusive).
          #
          # @param created_at_lt [Time] Query param: Return sessions created before this time (exclusive).
          #
          # @param created_at_lte [Time] Query param: Return sessions created at or before this time (inclusive).
          #
          # @param created_by_me [Boolean] Query param: When true, returns only sessions that the caller created. Default:
          #
          # @param include_archived [Boolean] Query param: When true, includes archived sessions. Default: false (exclude arch
          #
          # @param limit [Integer] Query param: Maximum results per page. Default 100, maximum 100.
          #
          # @param memory_store_id [String] Query param: Filter sessions whose resources contain a `memory_store` with this
          #
          # @param order [Symbol, Anthropic::Models::Beta::Bedrock::BedrockSessionListParams::Order] Query param: Sort direction for results, ordered by `created_at`. Defaults to
          #
          # @param page [String] Query param: Opaque pagination cursor from a previous response.
          #
          # @param statuses [Array<Symbol, Anthropic::Models::Beta::Bedrock::BedrockSessionListParams::Status>] Query param: Filter by session status. Repeat the parameter to match any of mult
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Internal::BidirectionalPageCursor<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItem>]
          #
          # @see Anthropic::Models::Beta::Bedrock::BedrockSessionListParams
          def list(params = {})
            query_params =
              [
                :agent_id,
                :agent_version,
                :created_at_gt,
                :created_at_gte,
                :created_at_lt,
                :created_at_lte,
                :created_by_me,
                :include_archived,
                :limit,
                :memory_store_id,
                :order,
                :page,
                :statuses
              ]
            parsed, options = Anthropic::Beta::Bedrock::BedrockSessionListParams.dump_request(params)
            query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
            @client.request(
              qualifiers: {beta: "true", bedrock: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::SESSIONS_LIST,
              span_route: "/v1/sessions",
              span_query: %w[
                agent_id
                agent_version
                created_at[gt]
                created_at[gte]
                created_at[lt]
                created_at[lte]
                created_by_me
                include_archived
                limit
                memory_store_id
                order
                page
                statuses
              ],
              method: :get,
              path: "v1/sessions",
              query: query.transform_keys(
                created_at_gt: "created_at[gt]",
                created_at_gte: "created_at[gte]",
                created_at_lt: "created_at[lt]",
                created_at_lte: "created_at[lte]"
              ),
              headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
              page: Anthropic::Internal::BidirectionalPageCursor,
              model: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItem,
              options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
            )
          end

          # Delete Session
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Bedrock::BedrockSessionDeleteParams} for more details.
          #
          # @overload delete(session_id, betas: nil, request_options: {})
          #
          # @param session_id [String] Unique identifier of the session to delete.
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Models::Beta::BetaManagedAgentsDeletedSession]
          #
          # @see Anthropic::Models::Beta::Bedrock::BedrockSessionDeleteParams
          def delete(session_id, params = {})
            parsed, options = Anthropic::Beta::Bedrock::BedrockSessionDeleteParams.dump_request(
              params,
              :session_id
            )
            @client.request(
              qualifiers: {beta: "true", bedrock: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::SESSIONS_DELETE,
              span_attributes: {"anthropic.session.id" => session_id},
              span_route: "/v1/sessions/{session_id}",
              method: :delete,
              path: ["v1/sessions/%1$s", session_id],
              headers: parsed.transform_keys(betas: "anthropic-beta"),
              model: Anthropic::Beta::BetaManagedAgentsDeletedSession,
              options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
            )
          end

          # Archive Session
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Bedrock::BedrockSessionArchiveParams} for more
          # details.
          #
          # @overload archive(session_id, betas: nil, request_options: {})
          #
          # @param session_id [String] Unique identifier of the session to archive.
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSession]
          #
          # @see Anthropic::Models::Beta::Bedrock::BedrockSessionArchiveParams
          def archive(session_id, params = {})
            parsed, options = Anthropic::Beta::Bedrock::BedrockSessionArchiveParams.dump_request(
              params,
              :session_id
            )
            @client.request(
              qualifiers: {beta: "true", bedrock: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::SESSIONS_ARCHIVE,
              span_attributes: {"anthropic.session.id" => session_id},
              span_route: "/v1/sessions/{session_id}/archive",
              method: :post,
              path: ["v1/sessions/%1$s/archive", session_id],
              headers: parsed.transform_keys(betas: "anthropic-beta"),
              model: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession,
              options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
            )
          end

          # @api private
          #
          # @param client [Anthropic::Client]
          def initialize(client:)
            @client = client
            @events = Anthropic::Resources::Beta::Bedrock::BedrockSessions::BedrockEvents.new(client: client)
            @threads = Anthropic::Resources::Beta::Bedrock::BedrockSessions::BedrockThreads.new(client: client)
          end
        end
      end
    end
  end
end
