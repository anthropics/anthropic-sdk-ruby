# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class DeploymentRuns
        # Get Deployment Run
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::DeploymentRunRetrieveParams} for more details.
        #
        # @overload retrieve(deployment_run_id, betas: nil, workspace_id: nil, request_options: {})
        #
        # @param deployment_run_id [String] Unique identifier of the deployment run.
        #
        # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
        #
        # @param workspace_id [String] Optional header to select the Workspace for this request. The value is a Workspa
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Models::Beta::BetaManagedAgentsDeploymentRun]
        #
        # @see Anthropic::Models::Beta::DeploymentRunRetrieveParams
        def retrieve(deployment_run_id, params = {})
          parsed, options = Anthropic::Beta::DeploymentRunRetrieveParams.dump_request(
            params,
            :deployment_run_id
          )
          @client.request(
            qualifiers: {beta: "true"},
            span_name: Anthropic::Internal::Tracing::SpanName::DEPLOYMENT_RUNS_RETRIEVE,
            span_attributes: {"anthropic.deployment_run.id" => deployment_run_id},
            span_route: "/v1/deployment_runs/{deployment_run_id}",
            method: :get,
            path: ["v1/deployment_runs/%1$s", deployment_run_id],
            headers: parsed.transform_keys(betas: "anthropic-beta", workspace_id: "anthropic-workspace-id"),
            model: Anthropic::Beta::BetaManagedAgentsDeploymentRun,
            options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
          )
        end

        # List Deployment Runs
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::DeploymentRunListParams} for more details.
        #
        # @overload list(created_at_gt: nil, created_at_gte: nil, created_at_lt: nil, created_at_lte: nil, deployment_id: nil, has_error: nil, limit: nil, page: nil, trigger_type: nil, betas: nil, workspace_id: nil, request_options: {})
        #
        # @param created_at_gt [Time] Query param: Return runs created strictly after this time (exclusive).
        #
        # @param created_at_gte [Time] Query param: Return runs created at or after this time (inclusive).
        #
        # @param created_at_lt [Time] Query param: Return runs created strictly before this time (exclusive).
        #
        # @param created_at_lte [Time] Query param: Return runs created at or before this time (inclusive).
        #
        # @param deployment_id [String] Query param: Filter to a specific deployment. Omit to list across all deployment
        #
        # @param has_error [Boolean] Query param: Filter: true for runs with non-null `error`, false for runs with no
        #
        # @param limit [Integer] Query param: Maximum results per page. Default 20, maximum 1000.
        #
        # @param page [String] Query param: Opaque pagination cursor. Pass `next_page` from the previous respon
        #
        # @param trigger_type [Symbol, Anthropic::Models::Beta::BetaManagedAgentsTriggerType] Query param: Filter runs by what triggered them. Omit to return all runs.
        #
        # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
        #
        # @param workspace_id [String] Header param: Optional header to select the Workspace for this request. The valu
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Beta::BetaManagedAgentsDeploymentRun>]
        #
        # @see Anthropic::Models::Beta::DeploymentRunListParams
        def list(params = {})
          query_params =
            [
              :created_at_gt,
              :created_at_gte,
              :created_at_lt,
              :created_at_lte,
              :deployment_id,
              :has_error,
              :limit,
              :page,
              :trigger_type
            ]
          parsed, options = Anthropic::Beta::DeploymentRunListParams.dump_request(params)
          query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
          @client.request(
            qualifiers: {beta: "true"},
            span_name: Anthropic::Internal::Tracing::SpanName::DEPLOYMENT_RUNS_LIST,
            span_route: "/v1/deployment_runs",
            span_query: %w[
              created_at[gt]
              created_at[gte]
              created_at[lt]
              created_at[lte]
              deployment_id
              has_error
              limit
              page
              trigger_type
            ],
            method: :get,
            path: "v1/deployment_runs",
            query: query.transform_keys(
              created_at_gt: "created_at[gt]",
              created_at_gte: "created_at[gte]",
              created_at_lt: "created_at[lt]",
              created_at_lte: "created_at[lte]"
            ),
            headers: parsed.except(*query_params).transform_keys(
              betas: "anthropic-beta",
              workspace_id: "anthropic-workspace-id"
            ),
            page: Anthropic::Internal::PageCursor,
            model: Anthropic::Beta::BetaManagedAgentsDeploymentRun,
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
