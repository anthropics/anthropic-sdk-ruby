# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Organization
        class Analytics
          class Usage
            # Get token usage across a date range, broken out by dimension.
            #
            # Returns one row per combination of the requested `group_by[]` dimensions (and
            # time bucket, when `time_bucket_width` is set) that has usage in the range,
            # ranked by the `order_by` metric or ordered by time bucket; every combination is
            # returned across pages. With no `group_by[]` and no `time_bucket_width`, a single
            # row aggregates the whole range. Includes all usage, whether or not it is
            # attributable to a seat user. Requires an API key with the `read:analytics`
            # scope, or an Admin API key. This endpoint is in beta and is not available to
            # organizations with HIPAA readiness enabled: their API requests return a 400
            # error. A parent organization's report across its child organizations leaves out
            # the child organizations that have HIPAA readiness enabled. If the parent has
            # child organizations and all of them have HIPAA readiness enabled, the request
            # returns a 400 error.
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Organization::Analytics::UsageListParams} for more
            # details.
            #
            # @overload list(starting_at:, actor_ids: nil, actor_types: nil, agent_ids: nil, api_key_ids: nil, claude_project_ids: nil, claude_tag_categories: nil, claude_tag_user_ids: nil, context_windows: nil, deployment_ids: nil, ending_at: nil, environment_ids: nil, exclude_deleted_users: nil, group_by: nil, inference_geos: nil, limit: nil, models: nil, order: nil, order_by: nil, organization_ids: nil, page: nil, products: nil, rbac_group_ids: nil, service_tiers: nil, session_ids: nil, slack_channel_ids: nil, speeds: nil, tags: nil, time_bucket_width: nil, user_profile_ids: nil, workspace_ids: nil, betas: nil, request_options: {})
            #
            # @param starting_at [Time] Query param: Start of range, inclusive. RFC 3339 tz-aware. Must be no earlier th
            #
            # @param actor_ids [Array<String>, nil] Query param: Filter to usage attributed to specific identities, by tagged ID: a
            #
            # @param actor_types [Array<Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsActorType>, nil] Query param: Filter to usage attributed to specific kinds of identity. Use
            #
            # @param agent_ids [Array<String>, nil] Query param: Filter to usage incurred by sessions of specific Claude Managed Age
            #
            # @param api_key_ids [Array<String>, nil] Query param: Filter to usage authenticated by specific API keys, by tagged API k
            #
            # @param claude_project_ids [Array<String>, nil] Query param: Filter to usage in specific claude.ai Projects, by Project ID (for
            #
            # @param claude_tag_categories [Array<Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsClaudeTagCategory>, nil] Query param: Filter to Claude Tag (Claude in Slack) usage in specific spend cate
            #
            # @param claude_tag_user_ids [Array<String>, nil] Query param: Filter to Claude Tag (Claude in Slack) usage attributed to specific
            #
            # @param context_windows [Array<Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsContextWindow>, nil] Query param: Filter to specific context-window pricing tiers. Use
            #
            # @param deployment_ids [Array<String>, nil] Query param: Filter to usage incurred by Claude Managed Agents sessions that spe
            #
            # @param ending_at [Time, nil] Query param: End of range, exclusive. Required when `time_bucket_width` is set.
            #
            # @param environment_ids [Array<String>, nil] Query param: Filter to usage incurred by Claude Managed Agents sessions that ran
            #
            # @param exclude_deleted_users [Boolean] Query param: If true, omit rows whose `actor` is a `user_actor` with
            #
            # @param group_by [Array<Symbol, Anthropic::Models::Beta::Organization::Analytics::BetaAnalyticsUsageGroupBy, String>, nil] Query param: Dimensions to break usage out by (at most 5): one row per combinati
            #
            # @param inference_geos [Array<Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsInferenceGeoFilter>, nil] Query param: Filter to specific inference regions. `not_available` matches rows
            #
            # @param limit [Integer] Query param: Number of rows per page (1-1000, default 20). `cost_type`/
            #
            # @param models [Array<String>, nil] Query param: Models to include. Defaults to all models. Use `group_by[]=model` t
            #
            # @param order [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsUsageCostSortOrder] Query param: Sort direction of the `order_by` metric, or of the time buckets whe
            #
            # @param order_by [Symbol, Anthropic::Models::Beta::Organization::Analytics::BetaAnalyticsUsageOrderBy] Query param: Row order. A metric ranks rows by that metric in the `order` direct
            #
            # @param organization_ids [Array<String>, nil] Query param: Filter a parent organization's report to specific child organizatio
            #
            # @param page [String, nil] Query param: Opaque cursor from a previous response's `next_page` field.
            #
            # @param products [Array<Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsUsageCostProductFilter>, nil] Query param: Product surfaces to include. Defaults to all products.
            #
            # @param rbac_group_ids [Array<String>, nil] Query param: Filter to usage attributed to specific RBAC groups. Accepts tagged
            #
            # @param service_tiers [Array<Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsServiceTier>, nil] Query param: Filter to specific service tiers. Use `group_by[]=service_tier` to
            #
            # @param session_ids [Array<String>, nil] Query param: Filter to usage incurred by specific Claude Managed Agents sessions
            #
            # @param slack_channel_ids [Array<String>, nil] Query param: Filter to usage originating from specific Slack channels. Use
            #
            # @param speeds [Array<Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsSpeed>, nil] Query param: Filter to fast or standard inference mode. Use `group_by[]=speed` t
            #
            # @param tags [Anthropic::Models::Beta::Organization::Analytics::UsageListParams::Tags] Query param: Filters by the tags of the claude.ai Project the usage ran in, such
            #
            # @param time_bucket_width [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsTimeBucketWidth, nil] Query param: Time-bucket granularity. When set, rows are returned per time bucke
            #
            # @param user_profile_ids [Array<String>, nil] Query param: Filter to usage attributed to specific user profiles, by tagged use
            #
            # @param workspace_ids [Array<String>, nil] Query param: Filter to usage in specific workspaces, by tagged workspace ID (
            #
            # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
            #
            # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [Anthropic::Internal::ReportPageCursor<Anthropic::Models::Beta::Organization::Analytics::BetaAnalyticsUsageItem>]
            #
            # @see Anthropic::Models::Beta::Organization::Analytics::UsageListParams
            def list(params)
              query_params =
                [
                  :starting_at,
                  :actor_ids,
                  :actor_types,
                  :agent_ids,
                  :api_key_ids,
                  :claude_project_ids,
                  :claude_tag_categories,
                  :claude_tag_user_ids,
                  :context_windows,
                  :deployment_ids,
                  :ending_at,
                  :environment_ids,
                  :exclude_deleted_users,
                  :group_by,
                  :inference_geos,
                  :limit,
                  :models,
                  :order,
                  :order_by,
                  :organization_ids,
                  :page,
                  :products,
                  :rbac_group_ids,
                  :service_tiers,
                  :session_ids,
                  :slack_channel_ids,
                  :speeds,
                  :tags,
                  :time_bucket_width,
                  :user_profile_ids,
                  :workspace_ids
                ]
              parsed, options = Anthropic::Beta::Organization::Analytics::UsageListParams.dump_request(params)
              query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
              @client.request(
                qualifiers: {beta: "true"},
                span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_ANALYTICS_USAGE_LIST,
                span_route: "/v1/organizations/analytics/usage",
                span_query: %w[
                  actor_ids
                  actor_types
                  agent_ids
                  api_key_ids
                  claude_project_ids
                  claude_tag_categories
                  claude_tag_user_ids
                  context_windows
                  deployment_ids
                  ending_at
                  environment_ids
                  exclude_deleted_users
                  group_by
                  inference_geos
                  limit
                  models
                  order
                  order_by
                  organization_ids
                  page
                  products
                  rbac_group_ids
                  service_tiers
                  session_ids
                  slack_channel_ids
                  speeds
                  starting_at
                  tags
                  time_bucket_width
                  user_profile_ids
                  workspace_ids
                ],
                method: :get,
                path: "v1/organizations/analytics/usage",
                query: query,
                headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
                page: Anthropic::Internal::ReportPageCursor,
                model: Anthropic::Beta::Organization::Analytics::BetaAnalyticsUsageItem,
                options: {extra_headers: {"anthropic-beta" => "analytics-usage-cost-2026-08-24"}, **options}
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
  end
end
