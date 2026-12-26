# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Analytics
          # @see Anthropic::Resources::Beta::Organization::Analytics::Cost#list
          class CostListParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            # @!attribute starting_at
            #   Start of range, inclusive. RFC 3339 tz-aware. Must be no earlier than
            #   2026-01-01T00:00:00Z and, on the first page, on a UTC day no more than 456 days
            #   before the current UTC day.
            #
            #   @return [Time]
            required :starting_at, Time

            # @!attribute actor_ids
            #   Filter to usage attributed to specific identities, by tagged ID: a `user_...`,
            #   `svac_...` (service account), or `apikey_...` ID. An `apikey_` entry matches
            #   only usage attributed to the key itself, not usage on that key attributed to a
            #   user or service account (use `api_key_ids[]` for every request a key
            #   authenticated). Federated identities have no tagged ID; select them with
            #   `actor_types[]`. Use `group_by[]=actor` to break out per-identity values.
            #
            #   @return [Array<String>, nil]
            optional :actor_ids, Anthropic::Internal::Type::ArrayOf[String], nil?: true

            # @!attribute actor_types
            #   Filter to usage attributed to specific kinds of identity. Use
            #   `group_by[]=actor_type` to break out per-kind values.
            #
            #   @return [Array<Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsActorType>, nil]
            optional :actor_types,
                     -> {
                       Anthropic::Internal::Type::ArrayOf[
                         enum: Anthropic::Beta::Organization::BetaAnalyticsActorType
                       ]
                     },
                     nil?: true

            # @!attribute agent_ids
            #   Filter to usage incurred by sessions of specific Claude Managed Agents agents.
            #   Use `group_by[]=agent_id` to break out per-agent values.
            #
            #   @return [Array<String>, nil]
            optional :agent_ids, Anthropic::Internal::Type::ArrayOf[String], nil?: true

            # @!attribute api_key_ids
            #   Filter to usage authenticated by specific API keys, by tagged API key ID
            #   (`apikey_...`), whichever identity the usage is attributed to. Include an empty
            #   entry (`api_key_ids[]=`) to also match usage that no API key authenticated. Use
            #   `group_by[]=api_key_id` to break out per-key values; usage without a key has a
            #   null `api_key_id`.
            #
            #   @return [Array<String>, nil]
            optional :api_key_ids, Anthropic::Internal::Type::ArrayOf[String], nil?: true

            # @!attribute claude_project_ids
            #   Filter to usage in specific claude.ai Projects, by Project ID (for example
            #   `claude_proj_...` or `chan_...`), matched exactly. Usage outside a Project never
            #   matches. Use `group_by[]=claude_project_id` to break out per-Project values.
            #
            #   @return [Array<String>, nil]
            optional :claude_project_ids, Anthropic::Internal::Type::ArrayOf[String], nil?: true

            # @!attribute claude_tag_categories
            #   Filter to Claude Tag (Claude in Slack) usage in specific spend categories. Usage
            #   with no category never matches. Use `group_by[]=claude_tag_category` to break
            #   out per-category values.
            #
            #   @return [Array<Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsClaudeTagCategory>, nil]
            optional :claude_tag_categories,
                     -> {
                       Anthropic::Internal::Type::ArrayOf[
                         enum: Anthropic::Beta::Organization::BetaAnalyticsClaudeTagCategory
                       ]
                     },
                     nil?: true

            # @!attribute claude_tag_user_ids
            #   Filter to Claude Tag (Claude in Slack) usage attributed to specific Slack users,
            #   by Slack user ID (for example `U0123ABCDEF`), not claude.ai user ID. Usage that
            #   is not Claude Tag, and Claude Tag usage not attributed to a single user, never
            #   matches. Use `group_by[]=claude_tag_user_id` to break out per-user values.
            #
            #   @return [Array<String>, nil]
            optional :claude_tag_user_ids, Anthropic::Internal::Type::ArrayOf[String], nil?: true

            # @!attribute context_windows
            #   Filter to specific context-window pricing tiers. Use `group_by[]=context_window`
            #   to break out per-tier values.
            #
            #   @return [Array<Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsContextWindow>, nil]
            optional :context_windows,
                     -> {
                       Anthropic::Internal::Type::ArrayOf[
                         enum: Anthropic::Beta::Organization::BetaAnalyticsContextWindow
                       ]
                     },
                     nil?: true

            # @!attribute deployment_ids
            #   Filter to usage incurred by Claude Managed Agents sessions that specific
            #   deployments started. Use `group_by[]=deployment_id` to break out per-deployment
            #   values.
            #
            #   @return [Array<String>, nil]
            optional :deployment_ids, Anthropic::Internal::Type::ArrayOf[String], nil?: true

            # @!attribute ending_at
            #   End of range, exclusive. Required when `time_bucket_width` is set. Without
            #   `time_bucket_width`, defaults to the earlier of now and `starting_at` + 31 days.
            #   The range may span at most 31 days. With `claude_project_id` or a tag in
            #   `group_by[]`, the limit can be lower and `ending_at` can be required: see the
            #   `claude_project_id` row field and `group_by[]`. A `starting_at` or `ending_at`
            #   in the last second of a minute, such as 23:59:59, counts as the start of the
            #   next minute.
            #
            #   @return [Time, nil]
            optional :ending_at, Time, nil?: true

            # @!attribute environment_ids
            #   Filter to usage incurred by Claude Managed Agents sessions that ran in specific
            #   environments. Use `group_by[]=environment_id` to break out per-environment
            #   values.
            #
            #   @return [Array<String>, nil]
            optional :environment_ids, Anthropic::Internal::Type::ArrayOf[String], nil?: true

            # @!attribute exclude_deleted_users
            #   If true, omit rows whose `actor` is a `user_actor` with `deleted: true`.
            #   Requires `group_by[]=actor`. Rows for other actor types, and rows whose `actor`
            #   is null, are always kept. A page may contain fewer than `limit` rows; use
            #   `has_more` and `next_page` to paginate as usual.
            #
            #   @return [Boolean, nil]
            optional :exclude_deleted_users, Anthropic::Internal::Type::Boolean

            # @!attribute group_by
            #   Dimensions to break cost out by (at most 5, not counting `cost_type` and
            #   `token_type`): one row per combination of their values with cost in the range
            #   (and per time bucket, when `time_bucket_width` is set), every combination
            #   returned across pages rather than a capped top set. `cost_type` and `token_type`
            #   do not count toward `limit`: `cost_type` returns one row per cost component
            #   (tokens, web search, code execution, and `session_usage`, Claude Managed Agents
            #   session time); `token_type` returns one row per token type, each with
            #   `cost_type: "tokens"`; combining both returns the per-token-type rows plus the
            #   web-search, code-execution and session-usage rows. When omitted, a single row
            #   aggregates the whole range. Also takes up to 5 claude.ai Project tags, as
            #   `tags.claude_project[<key>]`, such as `tags.claude_project[cost_code]`; these
            #   don't count toward the 5 dimensions. `tags.claude_apps[<key>]` tags work the
            #   same way, and the two kinds share the limit of 5. A `tags.claude_apps[<key>]`
            #   tag shows the chat or session's value for usage with no `claude_project_id`, and
            #   otherwise the Project's value. If the Project has no value for the key, it's
            #   null. A value set on a chat or session while it's in that Project may or may not
            #   count. With `time_bucket_width` "1h" or "1m", `group_by[]` takes only 1 tag.
            #   Grouping by a tag has the date-range limits given on the `claude_project_id` row
            #   field, and cannot be combined with `group_by[]=rbac_group_id` or the
            #   `rbac_group_ids[]` filter. For those date-range limits, one
            #   `tags.claude_apps[<key>]` key counts as grouping by Project. Beside
            #   `claude_project_id`, it needs daily buckets or none. Beside a Project tag or
            #   another `tags.claude_apps[<key>]` key, it counts as another dimension for those
            #   limits, though not toward the 5 dimensions. For a parent organization's API key,
            #   or where the organization can't use these tags, a request that groups by one
            #   gets a 400.
            #
            #   @return [Array<Symbol, Anthropic::Models::Beta::Organization::Analytics::BetaAnalyticsCostGroupBy, String>, nil]
            optional :group_by,
                     -> {
                       Anthropic::Internal::Type::ArrayOf[
                         union: Anthropic::Beta::Organization::Analytics::CostListParams::GroupBy
                       ]
                     },
                     nil?: true

            # @!attribute inference_geos
            #   Filter to specific inference regions. `not_available` matches rows where the
            #   region is unset. Use `group_by[]=inference_geo` to break out per-region values.
            #
            #   @return [Array<Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsInferenceGeoFilter>, nil]
            optional :inference_geos,
                     -> {
                       Anthropic::Internal::Type::ArrayOf[
                         enum: Anthropic::Beta::Organization::BetaAnalyticsInferenceGeoFilter
                       ]
                     },
                     nil?: true

            # @!attribute limit
            #   Number of rows per page (1-1000, default 20). `cost_type`/`token_type` fan-out
            #   rows (cost endpoint only) do not count toward this limit, so `data` can exceed
            #   it.
            #
            #   @return [Integer, nil]
            optional :limit, Integer

            # @!attribute models
            #   Models to include. Defaults to all models. Use `group_by[]=model` to break out
            #   per-model values.
            #
            #   @return [Array<String>, nil]
            optional :models, Anthropic::Internal::Type::ArrayOf[String], nil?: true

            # @!attribute order
            #   Sort direction of the `order_by` metric, or of the time buckets when `order_by`
            #   is `time` and `time_bucket_width` is set. Defaults to `desc`.
            #
            #   @return [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsUsageCostSortOrder, nil]
            optional :order, enum: -> { Anthropic::Beta::Organization::BetaAnalyticsUsageCostSortOrder }

            # @!attribute order_by
            #   Row order. A metric ranks rows by that metric in the `order` direction. `time`
            #   orders rows by time bucket in the `order` direction (newest first by default)
            #   and, within a bucket, by `amount`, highest first. `time` takes effect only with
            #   `time_bucket_width`; without it, `time` is the same as `amount`. Defaults to
            #   `amount`.
            #
            #   @return [Symbol, Anthropic::Models::Beta::Organization::Analytics::BetaAnalyticsCostOrderBy, nil]
            optional :order_by,
                     enum: -> { Anthropic::Beta::Organization::Analytics::BetaAnalyticsCostOrderBy }

            # @!attribute organization_ids
            #   Filter a parent organization's report to specific child organizations, by
            #   organization UUID or `org_` ID; an ID that is not one of its child organizations
            #   matches nothing. The report leaves out child organizations with HIPAA readiness
            #   enabled, and naming one returns a 400 error. Requires an API key created at the
            #   parent organization level. Use `group_by[]=organization_id` to break out
            #   per-organization values.
            #
            #   @return [Array<String>, nil]
            optional :organization_ids, Anthropic::Internal::Type::ArrayOf[String], nil?: true

            # @!attribute page
            #   Opaque cursor from a previous response's `next_page` field.
            #
            #   @return [String, nil]
            optional :page, String, nil?: true

            # @!attribute products
            #   Product surfaces to include. Defaults to all products.
            #
            #   @return [Array<Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsUsageCostProductFilter>, nil]
            optional :products,
                     -> {
                       Anthropic::Internal::Type::ArrayOf[
                         enum: Anthropic::Beta::Organization::BetaAnalyticsUsageCostProductFilter
                       ]
                     },
                     nil?: true

            # @!attribute rbac_group_ids
            #   Filter to usage attributed to specific RBAC groups. Accepts tagged RBAC group
            #   IDs (`rbac_group_...`) or bare group UUIDs. A row matches when the user belonged
            #   to any of the listed groups on the (UTC) day the usage occurred; usage with no
            #   group attribution never matches.
            #
            #   @return [Array<String>, nil]
            optional :rbac_group_ids, Anthropic::Internal::Type::ArrayOf[String], nil?: true

            # @!attribute service_tiers
            #   Filter to specific service tiers. Use `group_by[]=service_tier` to break out
            #   per-tier values.
            #
            #   @return [Array<Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsServiceTier>, nil]
            optional :service_tiers,
                     -> {
                       Anthropic::Internal::Type::ArrayOf[
                         enum: Anthropic::Beta::Organization::BetaAnalyticsServiceTier
                       ]
                     },
                     nil?: true

            # @!attribute session_ids
            #   Filter to usage incurred by specific Claude Managed Agents sessions, by tagged
            #   session ID (`sesn_...`). Use `group_by[]=session_id` to break out per-session
            #   values.
            #
            #   @return [Array<String>, nil]
            optional :session_ids, Anthropic::Internal::Type::ArrayOf[String], nil?: true

            # @!attribute slack_channel_ids
            #   Filter to usage originating from specific Slack channels. Use
            #   `group_by[]=slack_channel_id` to break out per-channel values.
            #
            #   @return [Array<String>, nil]
            optional :slack_channel_ids, Anthropic::Internal::Type::ArrayOf[String], nil?: true

            # @!attribute speeds
            #   Filter to fast or standard inference mode. Use `group_by[]=speed` to break out
            #   per-mode values.
            #
            #   @return [Array<Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsSpeed>, nil]
            optional :speeds,
                     -> {
                       Anthropic::Internal::Type::ArrayOf[
                         enum: Anthropic::Beta::Organization::BetaAnalyticsSpeed
                       ]
                     },
                     nil?: true

            # @!attribute tags
            #   Filters by tag value. `tags[claude_project][cost_code][]=CC4410` matches the
            #   tags of the claude.ai Project the usage ran in.
            #   `tags[claude_apps][cost_code][]=CC4410` matches the value that
            #   `tags.claude_apps[cost_code]` shows in `group_by[]`. Values for one key combine
            #   with OR, and different keys combine with AND. An empty value matches usage with
            #   no value for that key. A request may hold at most 20 values across all keys. A
            #   filter's keys and values are part of the URL, so they can appear in request
            #   logs. For a parent organization's API key, or where the organization can't use
            #   these tags, a request with this filter gets a 400.
            #
            #   @return [Anthropic::Models::Beta::Organization::Analytics::CostListParams::Tags, nil]
            optional :tags, -> { Anthropic::Beta::Organization::Analytics::CostListParams::Tags }

            # @!attribute time_bucket_width
            #   Time-bucket granularity. When set, rows are returned per time bucket (one per
            #   bucket and dimension combination with usage) and each row's `starting_at` and
            #   `ending_at` are that bucket's bounds; the time bucket counts toward `limit`.
            #   `ending_at` is required when `time_bucket_width` is set, and with
            #   `time_bucket_width="1m"` the range may span at most 24 hours, or 6 hours when
            #   `group_by[]` has `claude_project_id` or a tag. When omitted, each row aggregates
            #   the requested range with `starting_at` and `ending_at` each rounded down to the
            #   hour.
            #
            #   @return [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsTimeBucketWidth, nil]
            optional :time_bucket_width,
                     enum: -> { Anthropic::Beta::Organization::BetaAnalyticsTimeBucketWidth },
                     nil?: true

            # @!attribute user_profile_ids
            #   Filter to usage attributed to specific user profiles, by tagged user profile ID
            #   (`uprof_...`). Use `group_by[]=user_profile_id` to break out per-profile values.
            #
            #   @return [Array<String>, nil]
            optional :user_profile_ids, Anthropic::Internal::Type::ArrayOf[String], nil?: true

            # @!attribute workspace_ids
            #   Filter to usage in specific workspaces, by tagged workspace ID (`wrkspc_...`).
            #   Use `group_by[]=workspace_id` to break out per-workspace values.
            #
            #   @return [Array<String>, nil]
            optional :workspace_ids, Anthropic::Internal::Type::ArrayOf[String], nil?: true

            # @!attribute betas
            #   This endpoint is in beta: requests must send `analytics-usage-cost-2026-08-24`
            #   in this header.
            #
            #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
            optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

            # @!method initialize(starting_at:, actor_ids: nil, actor_types: nil, agent_ids: nil, api_key_ids: nil, claude_project_ids: nil, claude_tag_categories: nil, claude_tag_user_ids: nil, context_windows: nil, deployment_ids: nil, ending_at: nil, environment_ids: nil, exclude_deleted_users: nil, group_by: nil, inference_geos: nil, limit: nil, models: nil, order: nil, order_by: nil, organization_ids: nil, page: nil, products: nil, rbac_group_ids: nil, service_tiers: nil, session_ids: nil, slack_channel_ids: nil, speeds: nil, tags: nil, time_bucket_width: nil, user_profile_ids: nil, workspace_ids: nil, betas: nil, request_options: {})
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Organization::Analytics::CostListParams} for more
            #   details.
            #
            #   @param starting_at [Time] Start of range, inclusive. RFC 3339 tz-aware.
            #
            #   @param actor_ids [Array<String>, nil] Filter to usage attributed to specific identities, by tagged ID: a `user_...`…
            #
            #   @param actor_types [Array<Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsActorType>, nil] Filter to usage attributed to specific kinds of identity.
            #
            #   @param agent_ids [Array<String>, nil] Filter to usage incurred by sessions of specific Claude Managed Agents agents.
            #
            #   @param api_key_ids [Array<String>, nil] Filter to usage authenticated by specific API keys, by tagged API key ID…
            #
            #   @param claude_project_ids [Array<String>, nil] Filter to usage in specific claude.ai Projects, by Project ID (for example…
            #
            #   @param claude_tag_categories [Array<Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsClaudeTagCategory>, nil] Filter to Claude Tag (Claude in Slack) usage in specific spend categories.
            #
            #   @param claude_tag_user_ids [Array<String>, nil] Filter to Claude Tag (Claude in Slack) usage attributed to specific Slack…
            #
            #   @param context_windows [Array<Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsContextWindow>, nil] Filter to specific context-window pricing tiers.
            #
            #   @param deployment_ids [Array<String>, nil] Filter to usage incurred by Claude Managed Agents sessions that specific…
            #
            #   @param ending_at [Time, nil] End of range, exclusive. Required when `time_bucket_width` is set.
            #
            #   @param environment_ids [Array<String>, nil] Filter to usage incurred by Claude Managed Agents sessions that ran in specific…
            #
            #   @param exclude_deleted_users [Boolean] If true, omit rows whose `actor` is a `user_actor` with `deleted: true`.
            #
            #   @param group_by [Array<Symbol, Anthropic::Models::Beta::Organization::Analytics::BetaAnalyticsCostGroupBy, String>, nil] Dimensions to break cost out by (at most 5, not counting `cost_type` and…
            #
            #   @param inference_geos [Array<Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsInferenceGeoFilter>, nil] Filter to specific inference regions.
            #
            #   @param limit [Integer] Number of rows per page (1-1000, default 20).
            #
            #   @param models [Array<String>, nil] Models to include. Defaults to all models.
            #
            #   @param order [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsUsageCostSortOrder] Sort direction of the `order_by` metric, or of the time buckets when `order_by`…
            #
            #   @param order_by [Symbol, Anthropic::Models::Beta::Organization::Analytics::BetaAnalyticsCostOrderBy] Row order. A metric ranks rows by that metric in the `order` direction.
            #
            #   @param organization_ids [Array<String>, nil] Filter a parent organization's report to specific child organizations, by…
            #
            #   @param page [String, nil] Opaque cursor from a previous response's `next_page` field.
            #
            #   @param products [Array<Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsUsageCostProductFilter>, nil] Product surfaces to include. Defaults to all products.
            #
            #   @param rbac_group_ids [Array<String>, nil] Filter to usage attributed to specific RBAC groups.
            #
            #   @param service_tiers [Array<Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsServiceTier>, nil] Filter to specific service tiers.
            #
            #   @param session_ids [Array<String>, nil] Filter to usage incurred by specific Claude Managed Agents sessions, by tagged…
            #
            #   @param slack_channel_ids [Array<String>, nil] Filter to usage originating from specific Slack channels.
            #
            #   @param speeds [Array<Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsSpeed>, nil] Filter to fast or standard inference mode.
            #
            #   @param tags [Anthropic::Models::Beta::Organization::Analytics::CostListParams::Tags] Filters by tag value.
            #
            #   @param time_bucket_width [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsTimeBucketWidth, nil] Time-bucket granularity.
            #
            #   @param user_profile_ids [Array<String>, nil] Filter to usage attributed to specific user profiles, by tagged user profile ID…
            #
            #   @param workspace_ids [Array<String>, nil] Filter to usage in specific workspaces, by tagged workspace ID (`wrkspc_...`).
            #
            #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `analytics-usage-cost-2026-08-24`…
            #
            #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]

            module GroupBy
              extend Anthropic::Internal::Type::Union

              variant enum: -> { Anthropic::Beta::Organization::Analytics::BetaAnalyticsCostGroupBy }

              variant String

              # @!method self.variants
              #   @return [Array(Symbol, Anthropic::Models::Beta::Organization::Analytics::BetaAnalyticsCostGroupBy, String)]
            end

            class Tags < Anthropic::Internal::Type::BaseModel
              # @!attribute claude_apps
              #
              #   @return [Hash{Symbol=>Array<String>}, nil]
              optional :claude_apps,
                       Anthropic::Internal::Type::HashOf[Anthropic::Internal::Type::ArrayOf[String]]

              # @!attribute claude_project
              #
              #   @return [Hash{Symbol=>Array<String>}, nil]
              optional :claude_project,
                       Anthropic::Internal::Type::HashOf[Anthropic::Internal::Type::ArrayOf[String]]

              # @!method initialize(claude_apps: nil, claude_project: nil)
              #   Filters by tag value. `tags[claude_project][cost_code][]=CC4410` matches the
              #   tags of the claude.ai Project the usage ran in.
              #   `tags[claude_apps][cost_code][]=CC4410` matches the value that
              #   `tags.claude_apps[cost_code]` shows in `group_by[]`. Values for one key combine
              #   with OR, and different keys combine with AND. An empty value matches usage with
              #   no value for that key. A request may hold at most 20 values across all keys. A
              #   filter's keys and values are part of the URL, so they can appear in request
              #   logs. For a parent organization's API key, or where the organization can't use
              #   these tags, a request with this filter gets a 400.
              #
              #   @param claude_apps [Hash{Symbol=>Array<String>}]
              #   @param claude_project [Hash{Symbol=>Array<String>}]
            end
          end
        end
      end
    end
  end
end
