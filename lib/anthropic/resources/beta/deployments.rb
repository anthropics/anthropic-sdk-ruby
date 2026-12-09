# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Deployments
        # Create Deployment
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::DeploymentCreateParams} for more details.
        #
        # @overload create(agent:, environment_id:, initial_events:, name:, async_tools: nil, budget: nil, description: nil, metadata: nil, resources: nil, schedule: nil, vault_ids: nil, betas: nil, workspace_id: nil, request_options: {})
        #
        # @param agent [Anthropic::Models::Beta::BetaManagedAgentsAgentParams, String] Body param: Agent to deploy. Accepts the `agent` ID string, which pins the lates
        #
        # @param environment_id [String] Body param: ID of the `environment` defining the container configuration for ses
        #
        # @param initial_events [Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserMessageEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserDefineOutcomeEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSystemMessageEventParams>] Body param: Events to send to each session immediately after creation. At least
        #
        # @param name [String] Body param: Human-readable name for the deployment.
        #
        # @param async_tools [Anthropic::Models::Beta::BetaManagedAgentsSessionAsyncToolsEnabledParams, Anthropic::Models::Beta::BetaManagedAgentsSessionAsyncToolsDisabledParams] Body param: Whether the agent can keep working and respond to messages while its
        #
        # @param budget [Anthropic::Models::Beta::BetaManagedAgentsBudgetLimit, nil] Body param: Enforced spend ceiling stamped onto each session created from this d
        #
        # @param description [String, nil] Body param: Description of what the deployment does.
        #
        # @param metadata [Hash{Symbol=>String}] Body param: Arbitrary key-value metadata. Maximum 16 pairs, keys up to 64 chars,
        #
        # @param resources [Array<Anthropic::Models::Beta::BetaManagedAgentsGitHubRepositoryResourceParams, Anthropic::Models::Beta::BetaManagedAgentsFileResourceParams, Anthropic::Models::Beta::BetaManagedAgentsMemoryStoreResourceParam>] Body param: Resources (e.g. repositories, files) to mount into each session's co
        #
        # @param schedule [Anthropic::Models::Beta::BetaManagedAgentsScheduleParams, nil] Body param: Optional recurring cron schedule. When present, the deployment fires
        #
        # @param vault_ids [Array<String>] Body param: Vault IDs for stored credentials the agent can use during sessions c
        #
        # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
        #
        # @param workspace_id [String] Header param: Optional header to select the Workspace for this request. The valu
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Models::Beta::BetaManagedAgentsDeployment]
        #
        # @see Anthropic::Models::Beta::DeploymentCreateParams
        def create(params)
          parsed, options = Anthropic::Beta::DeploymentCreateParams.dump_request(params)
          header_params = {betas: "anthropic-beta", workspace_id: "anthropic-workspace-id"}
          @client.request(
            qualifiers: {beta: "true"},
            span_name: Anthropic::Internal::Tracing::SpanName::DEPLOYMENTS_CREATE,
            span_created_id: "anthropic.deployment.id",
            span_route: "/v1/deployments",
            method: :post,
            path: "v1/deployments",
            headers: parsed.slice(*header_params.keys).transform_keys(header_params),
            body: parsed.except(*header_params.keys),
            model: Anthropic::Beta::BetaManagedAgentsDeployment,
            options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
          )
        end

        # Get Deployment
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::DeploymentRetrieveParams} for more details.
        #
        # @overload retrieve(deployment_id, betas: nil, workspace_id: nil, request_options: {})
        #
        # @param deployment_id [String] Unique identifier of the deployment.
        #
        # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
        #
        # @param workspace_id [String] Optional header to select the Workspace for this request. The value is a Workspa
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Models::Beta::BetaManagedAgentsDeployment]
        #
        # @see Anthropic::Models::Beta::DeploymentRetrieveParams
        def retrieve(deployment_id, params = {})
          parsed, options = Anthropic::Beta::DeploymentRetrieveParams.dump_request(params, :deployment_id)
          @client.request(
            qualifiers: {beta: "true"},
            span_name: Anthropic::Internal::Tracing::SpanName::DEPLOYMENTS_RETRIEVE,
            span_attributes: {"anthropic.deployment.id" => deployment_id},
            span_route: "/v1/deployments/{deployment_id}",
            method: :get,
            path: ["v1/deployments/%1$s", deployment_id],
            headers: parsed.transform_keys(betas: "anthropic-beta", workspace_id: "anthropic-workspace-id"),
            model: Anthropic::Beta::BetaManagedAgentsDeployment,
            options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
          )
        end

        # Update Deployment
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::DeploymentUpdateParams} for more details.
        #
        # @overload update(deployment_id, agent: nil, async_tools: nil, budget: nil, description: nil, environment_id: nil, initial_events: nil, metadata: nil, name: nil, resources: nil, schedule: nil, vault_ids: nil, betas: nil, workspace_id: nil, request_options: {})
        #
        # @param deployment_id [String] Path param: Unique identifier of the deployment to update.
        #
        # @param agent [Anthropic::Models::Beta::BetaManagedAgentsAgentParams, String] Body param: Agent to deploy. Accepts the `agent` ID string, which re-pins to the
        #
        # @param async_tools [Anthropic::Models::Beta::BetaManagedAgentsSessionAsyncToolsEnabledParams, Anthropic::Models::Beta::BetaManagedAgentsSessionAsyncToolsDisabledParams] Body param: Whether the agent in future sessions can keep working and respond to
        #
        # @param budget [Anthropic::Models::Beta::BetaManagedAgentsBudgetLimit, nil] Body param: Spend ceiling for future sessions. Full replacement. Omit to preserv
        #
        # @param description [String, nil] Body param: Description. Omit to preserve; send empty string or null to clear.
        #
        # @param environment_id [String] Body param: ID of the `environment` where sessions run. Omit to preserve. Cannot
        #
        # @param initial_events [Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserMessageEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserDefineOutcomeEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSystemMessageEventParams>] Body param: Initial events. Full replacement. Omit to preserve. Cannot be cleare
        #
        # @param metadata [Hash{Symbol=>String, nil}, nil] Body param: Metadata patch. Set a key to a string to upsert it, or to null to de
        #
        # @param name [String] Body param: Human-readable name. Must be non-empty. Omit to preserve. Cannot be
        #
        # @param resources [Array<Anthropic::Models::Beta::BetaManagedAgentsGitHubRepositoryResourceParams, Anthropic::Models::Beta::BetaManagedAgentsFileResourceParams, Anthropic::Models::Beta::BetaManagedAgentsMemoryStoreResourceParam>, nil] Body param: Session resources. Full replacement. Omit to preserve; send empty ar
        #
        # @param schedule [Anthropic::Models::Beta::BetaManagedAgentsScheduleParams, nil] Body param: Cron schedule. Full replacement. Omit to preserve; send null to clea
        #
        # @param vault_ids [Array<String>, nil] Body param: Vault IDs. Full replacement. Omit to preserve; send empty array or n
        #
        # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
        #
        # @param workspace_id [String] Header param: Optional header to select the Workspace for this request. The valu
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Models::Beta::BetaManagedAgentsDeployment]
        #
        # @see Anthropic::Models::Beta::DeploymentUpdateParams
        def update(deployment_id, params = {})
          parsed, options = Anthropic::Beta::DeploymentUpdateParams.dump_request(params, :deployment_id)
          header_params = {betas: "anthropic-beta", workspace_id: "anthropic-workspace-id"}
          @client.request(
            qualifiers: {beta: "true"},
            span_name: Anthropic::Internal::Tracing::SpanName::DEPLOYMENTS_UPDATE,
            span_attributes: {"anthropic.deployment.id" => deployment_id},
            span_route: "/v1/deployments/{deployment_id}",
            method: :post,
            path: ["v1/deployments/%1$s", deployment_id],
            headers: parsed.slice(*header_params.keys).transform_keys(header_params),
            body: parsed.except(*header_params.keys),
            model: Anthropic::Beta::BetaManagedAgentsDeployment,
            options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
          )
        end

        # List Deployments
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::DeploymentListParams} for more details.
        #
        # @overload list(agent_id: nil, created_at_gte: nil, created_at_lte: nil, include_archived: nil, limit: nil, page: nil, status: nil, betas: nil, workspace_id: nil, request_options: {})
        #
        # @param agent_id [String] Query param: Filter by agent ID.
        #
        # @param created_at_gte [Time] Query param: Return deployments created at or after this time (inclusive).
        #
        # @param created_at_lte [Time] Query param: Return deployments created at or before this time (inclusive).
        #
        # @param include_archived [Boolean] Query param: When true, includes archived deployments. Default: false (exclude a
        #
        # @param limit [Integer] Query param: Maximum results per page. Default 20, maximum 100.
        #
        # @param page [String] Query param: Opaque pagination cursor.
        #
        # @param status [Symbol, Anthropic::Models::Beta::BetaManagedAgentsDeploymentStatus] Query param: Filter by status: `active` or `paused`. Omit for both. To include a
        #
        # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
        #
        # @param workspace_id [String] Header param: Optional header to select the Workspace for this request. The valu
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Beta::BetaManagedAgentsDeployment>]
        #
        # @see Anthropic::Models::Beta::DeploymentListParams
        def list(params = {})
          query_params = [
            :agent_id,
            :created_at_gte,
            :created_at_lte,
            :include_archived,
            :limit,
            :page,
            :status
          ]
          parsed, options = Anthropic::Beta::DeploymentListParams.dump_request(params)
          query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
          @client.request(
            qualifiers: {beta: "true"},
            span_name: Anthropic::Internal::Tracing::SpanName::DEPLOYMENTS_LIST,
            span_route: "/v1/deployments",
            span_query: %w[agent_id created_at[gte] created_at[lte] include_archived limit page status],
            method: :get,
            path: "v1/deployments",
            query: query.transform_keys(created_at_gte: "created_at[gte]", created_at_lte: "created_at[lte]"),
            headers: parsed.except(*query_params).transform_keys(
              betas: "anthropic-beta",
              workspace_id: "anthropic-workspace-id"
            ),
            page: Anthropic::Internal::PageCursor,
            model: Anthropic::Beta::BetaManagedAgentsDeployment,
            options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
          )
        end

        # Archive Deployment
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::DeploymentArchiveParams} for more details.
        #
        # @overload archive(deployment_id, betas: nil, workspace_id: nil, request_options: {})
        #
        # @param deployment_id [String] Unique identifier of the deployment to archive.
        #
        # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
        #
        # @param workspace_id [String] Optional header to select the Workspace for this request. The value is a Workspa
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Models::Beta::BetaManagedAgentsDeployment]
        #
        # @see Anthropic::Models::Beta::DeploymentArchiveParams
        def archive(deployment_id, params = {})
          parsed, options = Anthropic::Beta::DeploymentArchiveParams.dump_request(params, :deployment_id)
          @client.request(
            qualifiers: {beta: "true"},
            span_name: Anthropic::Internal::Tracing::SpanName::DEPLOYMENTS_ARCHIVE,
            span_attributes: {"anthropic.deployment.id" => deployment_id},
            span_route: "/v1/deployments/{deployment_id}/archive",
            method: :post,
            path: ["v1/deployments/%1$s/archive", deployment_id],
            headers: parsed.transform_keys(betas: "anthropic-beta", workspace_id: "anthropic-workspace-id"),
            model: Anthropic::Beta::BetaManagedAgentsDeployment,
            options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
          )
        end

        # Pause Deployment
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::DeploymentPauseParams} for more details.
        #
        # @overload pause(deployment_id, betas: nil, workspace_id: nil, request_options: {})
        #
        # @param deployment_id [String] Unique identifier of the deployment to pause.
        #
        # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
        #
        # @param workspace_id [String] Optional header to select the Workspace for this request. The value is a Workspa
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Models::Beta::BetaManagedAgentsDeployment]
        #
        # @see Anthropic::Models::Beta::DeploymentPauseParams
        def pause(deployment_id, params = {})
          parsed, options = Anthropic::Beta::DeploymentPauseParams.dump_request(params, :deployment_id)
          @client.request(
            qualifiers: {beta: "true"},
            span_name: Anthropic::Internal::Tracing::SpanName::DEPLOYMENTS_PAUSE,
            span_attributes: {"anthropic.deployment.id" => deployment_id},
            span_route: "/v1/deployments/{deployment_id}/pause",
            method: :post,
            path: ["v1/deployments/%1$s/pause", deployment_id],
            headers: parsed.transform_keys(betas: "anthropic-beta", workspace_id: "anthropic-workspace-id"),
            model: Anthropic::Beta::BetaManagedAgentsDeployment,
            options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
          )
        end

        # Run Deployment Now
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::DeploymentRunParams} for more details.
        #
        # @overload run(deployment_id, betas: nil, workspace_id: nil, request_options: {})
        #
        # @param deployment_id [String] Unique identifier of the deployment to run.
        #
        # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
        #
        # @param workspace_id [String] Optional header to select the Workspace for this request. The value is a Workspa
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Models::Beta::BetaManagedAgentsDeploymentRun]
        #
        # @see Anthropic::Models::Beta::DeploymentRunParams
        def run(deployment_id, params = {})
          parsed, options = Anthropic::Beta::DeploymentRunParams.dump_request(params, :deployment_id)
          @client.request(
            qualifiers: {beta: "true"},
            span_name: Anthropic::Internal::Tracing::SpanName::DEPLOYMENTS_RUN,
            span_attributes: {"anthropic.deployment.id" => deployment_id},
            span_route: "/v1/deployments/{deployment_id}/run",
            method: :post,
            path: ["v1/deployments/%1$s/run", deployment_id],
            headers: parsed.transform_keys(betas: "anthropic-beta", workspace_id: "anthropic-workspace-id"),
            model: Anthropic::Beta::BetaManagedAgentsDeploymentRun,
            options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
          )
        end

        # Unpause Deployment
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::DeploymentUnpauseParams} for more details.
        #
        # @overload unpause(deployment_id, betas: nil, workspace_id: nil, request_options: {})
        #
        # @param deployment_id [String] Unique identifier of the deployment to unpause.
        #
        # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
        #
        # @param workspace_id [String] Optional header to select the Workspace for this request. The value is a Workspa
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Models::Beta::BetaManagedAgentsDeployment]
        #
        # @see Anthropic::Models::Beta::DeploymentUnpauseParams
        def unpause(deployment_id, params = {})
          parsed, options = Anthropic::Beta::DeploymentUnpauseParams.dump_request(params, :deployment_id)
          @client.request(
            qualifiers: {beta: "true"},
            span_name: Anthropic::Internal::Tracing::SpanName::DEPLOYMENTS_UNPAUSE,
            span_attributes: {"anthropic.deployment.id" => deployment_id},
            span_route: "/v1/deployments/{deployment_id}/unpause",
            method: :post,
            path: ["v1/deployments/%1$s/unpause", deployment_id],
            headers: parsed.transform_keys(betas: "anthropic-beta", workspace_id: "anthropic-workspace-id"),
            model: Anthropic::Beta::BetaManagedAgentsDeployment,
            options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
          )
        end

        # @api private
        #
        # @param client [Anthropic::Client]
        def initialize(client:)
          @client = client
        end
      end
    end
  end
end
