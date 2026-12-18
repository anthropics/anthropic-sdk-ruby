# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Analytics
          class BetaAnalyticsCostGroup < Anthropic::Internal::Type::BaseModel
            # @!attribute actor
            #   The identity the usage is attributed to: the user if one is attributed, else the
            #   service account, else the federated (cloud-platform) identity, else the API key.
            #   Populated only when `actor` is in `group_by[]`; null for usage with no
            #   attributable identity, and for users' and federated identities' usage when the
            #   reader is a member who can see only some workspaces. Distinct identities the
            #   server cannot render also read null, each as its own row.
            #
            #   @return [Anthropic::Models::Beta::Organization::BetaAnalyticsReportUserActor, Anthropic::Models::Beta::Organization::BetaAnalyticsServiceAccountActor, Anthropic::Models::Beta::Organization::BetaAnalyticsFederatedActor, Anthropic::Models::Beta::Organization::BetaAnalyticsAPIActor, nil]
            required :actor, union: -> { Anthropic::Beta::Organization::BetaAnalyticsActor }, nil?: true

            # @!attribute actor_type
            #   Kind of identity the usage is attributed to; matches `actor.type` when `actor`
            #   is set. Populated only when `actor_type` is in `group_by[]`.
            #
            #   @return [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsActorType, nil]
            required :actor_type,
                     enum: -> { Anthropic::Beta::Organization::BetaAnalyticsActorType },
                     nil?: true

            # @!attribute agent_id
            #   Claude Managed Agents agent whose session incurred the usage. Populated only
            #   when `agent_id` is in `group_by[]`; null for usage outside a managed session.
            #
            #   @return [String, nil]
            required :agent_id, String, nil?: true

            # @!attribute api_key_id
            #   API key that authenticated the requests, as a tagged API key ID, whichever
            #   identity `actor` resolves to. Populated only when `api_key_id` is in
            #   `group_by[]`; null for usage not authenticated by an API key.
            #
            #   @return [String, nil]
            required :api_key_id, String, nil?: true

            # @!attribute claude_project_id
            #   claude.ai Project the usage ran in, as its Project ID (for example
            #   `claude_proj_...` or `chan_...`), never the Project name. Claude Enterprise
            #   organizations only: where the organization can't use this dimension, a request
            #   that groups or filters by it gets a 400. Null unless `claude_project_id` is in
            #   `group_by[]`; also null for usage outside a Project, for products that do not
            #   record a Project, for most usage from before Project IDs were captured, and for
            #   some usage that had no Project assigned when it ran. Grouping by it cannot be
            #   combined with `group_by[]=rbac_group_id` or the `rbac_group_ids[]` filter.
            #   Grouped only by it, by Project tags, or by both (on `/cost`, `cost_type` and
            #   `token_type` don't count as other dimensions), the date range may span at most 3
            #   days with `time_bucket_width` "1h" and at most 6 hours with "1m"; a parent
            #   organization's API key can group by it only with daily buckets or none, and
            #   can't group by a Project tag. Grouping by it or a Project tag with any other
            #   dimension needs daily buckets or none, an `ending_at`, and a date range of at
            #   most 3 days; a parent organization's API key can't group that way.
            #
            #   @return [String, nil]
            required :claude_project_id, String, nil?: true

            # @!attribute claude_tag_category
            #   Claude Tag (Claude in Slack) spend category: `engaged` (a person addressed
            #   Claude in a channel or thread), `proactive` (Claude responded without being
            #   addressed), `scheduled` (a scheduled routine ran), `monitoring` (Claude watching
            #   a channel it was asked to monitor), or `dm` (direct messages with Claude).
            #   Populated only when `claude_tag_category` is in `group_by[]`; null for usage
            #   that is not Claude Tag. New categories may be added over time.
            #
            #   @return [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsClaudeTagCategory, nil]
            required :claude_tag_category,
                     enum: -> { Anthropic::Beta::Organization::BetaAnalyticsClaudeTagCategory },
                     nil?: true

            # @!attribute claude_tag_user_id
            #   Slack user ID (for example `U0123ABCDEF`) of the member the Claude Tag (Claude
            #   in Slack) usage is attributed to, not a claude.ai user ID. Populated only when
            #   `claude_tag_user_id` is in `group_by[]`; null for usage that is not Claude Tag
            #   and for Claude Tag usage that is not attributed to a single user (for example
            #   `monitoring`, and `proactive` usage Claude initiated), so per-user rows can sum
            #   to less than the Claude Tag total. Cannot be combined with
            #   `group_by[]=rbac_group_id` or the `rbac_group_ids[]` filter.
            #
            #   @return [String, nil]
            required :claude_tag_user_id, String, nil?: true

            # @!attribute context_window
            #   Context-window pricing tier of the usage or cost. Null unless `context_window`
            #   is in `group_by[]`; it can also be null on grouped rows with no context-window
            #   tier, such as code execution.
            #
            #   @return [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsContextWindow, nil]
            required :context_window,
                     enum: -> { Anthropic::Beta::Organization::BetaAnalyticsContextWindow },
                     nil?: true

            # @!attribute cost_type
            #   Cost component breakdown; null when returning the combined total.
            #
            #   @return [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsGroupedCostType, nil]
            required :cost_type,
                     enum: -> { Anthropic::Beta::Organization::BetaAnalyticsGroupedCostType },
                     nil?: true

            # @!attribute deployment_id
            #   Deployment that started the Claude Managed Agents session. Populated only when
            #   `deployment_id` is in `group_by[]`; null for usage outside a managed session and
            #   for sessions no deployment started.
            #
            #   @return [String, nil]
            required :deployment_id, String, nil?: true

            # @!attribute environment_id
            #   Claude Managed Agents environment the session ran in. Populated only when
            #   `environment_id` is in `group_by[]`; null for usage outside a managed session.
            #
            #   @return [String, nil]
            required :environment_id, String, nil?: true

            # @!attribute inference_geo
            #   Inference region of the usage or cost. Null unless `inference_geo` is in
            #   `group_by[]`; it can also be null on grouped rows where the region is not set
            #   (the rows that `inference_geos[]=not_available` matches).
            #
            #   @return [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsUsageCostInferenceGeo, nil]
            required :inference_geo,
                     enum: -> { Anthropic::Beta::Organization::BetaAnalyticsUsageCostInferenceGeo },
                     nil?: true

            # @!attribute model
            #   Model that produced the usage or cost, as a model name in the form the
            #   `models[]` filter accepts (for example, `claude-opus-5-5`). Null unless `model`
            #   is in `group_by[]`; it can also be null on grouped rows whose usage or cost is
            #   not attributed to a specific model, such as code execution or some flat fees.
            #
            #   @return [String, nil]
            required :model, String, nil?: true

            # @!attribute organization_id
            #   UUID of the child organization the usage belongs to, on a parent organization's
            #   report across its children. Null unless `organization_id` is in `group_by[]`.
            #
            #   @return [String, nil]
            required :organization_id, String, nil?: true

            # @!attribute product
            #   Product surface that produced the usage or cost. Null unless product is in
            #   `group_by[]`; it can also be null on grouped rows whose usage cannot be
            #   attributed to a known surface. Values include `chat`, `claude_code`, `cowork`,
            #   `office_agent`, `claude_in_chrome`, `claude_design`, `claude_tag`,
            #   `chat_cowork_unified`, `claude_meetings`, and `science`. `claude_tag` is Claude
            #   Tag, the Claude product in Slack. `chat_cowork_unified` is Chat and Cowork
            #   unified, Cowork's features inside claude.ai chat: chat and Cowork usage by a
            #   member who has it turned on is reported under this value instead of `chat` or
            #   `cowork`. It is accepted as a filter only where Chat and Cowork unified is
            #   available. `claude_meetings` is work that Claude Meetings runs for the
            #   organization rather than for a user account. Some of that work is reported under
            #   `claude_code` instead, including work from before the organization's reports
            #   began to show `claude_meetings`. Other Claude Meetings usage, such as Claude
            #   using a member's connectors in a meeting, is reported as a member's own usage
            #   and not under `claude_meetings`. `science` is Claude Science. Use of the Claude
            #   Science plugin in chat and Cowork can be reported under `chat`, `cowork`, or
            #   `chat_cowork_unified` instead. `cc_security_autopatch` is work that Claude
            #   Security runs for the organization. Some unattributed usage is reported as
            #   "other".
            #
            #   @return [String, nil]
            required :product, String, nil?: true

            # @!attribute rbac_group_id
            #   RBAC group (team) the usage is attributed to, in the public tagged
            #   `rbac_group_...` spelling — the same spelling the activity resources use for
            #   this key, so the same team has one id across resources and it round-trips as an
            #   `rbac_group_ids[]` filter value. Populated only when `rbac_group_id` is in
            #   `group_by[]`. Any-membership semantics: a user in several groups contributes
            #   their full usage to each of those groups' rows, so the named-group rows overlap
            #   and their sum can exceed the org total. A null value is the single unassigned
            #   row: users in no group on that (UTC) day. For the true org total, run the same
            #   query without `group_by[]`.
            #
            #   @return [String, nil]
            required :rbac_group_id, String, nil?: true

            # @!attribute service_tier
            #   Service tier the usage was served at. Populated only when `service_tier` is in
            #   `group_by[]`; null for usage with no service tier (for example, code execution).
            #
            #   @return [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsServiceTier, nil]
            required :service_tier,
                     enum: -> { Anthropic::Beta::Organization::BetaAnalyticsServiceTier },
                     nil?: true

            # @!attribute session_id
            #   Claude Managed Agents session that incurred the usage. Populated only when
            #   `session_id` is in `group_by[]`; null for usage outside a managed session.
            #
            #   @return [String, nil]
            required :session_id, String, nil?: true

            # @!attribute slack_channel_id
            #   Slack channel the usage originated from. Populated only when `slack_channel_id`
            #   is in `group_by[]`; null for usage outside Slack, for some Claude Tag usage that
            #   has no channel recorded, and for usage recorded before channel attribution was
            #   enabled.
            #
            #   @return [String, nil]
            required :slack_channel_id, String, nil?: true

            # @!attribute speed
            #   Inference speed mode of the usage or cost: `fast` or `standard`. Null unless
            #   `speed` is in `group_by[]`.
            #
            #   @return [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsSpeed, nil]
            required :speed, enum: -> { Anthropic::Beta::Organization::BetaAnalyticsSpeed }, nil?: true

            # @!attribute tags
            #   The row's value for each tag in `group_by[]`, under its namespace, as in
            #   `{"claude_project": {"cost_code": "CC4410"}}`. A value is null for usage with no
            #   value for that key. Keys match ignoring case, so a row's key can differ in case
            #   from the key you sent. Under `claude_apps`, a value that isn't one of the key's
            #   values shows as `anthropic:unknown:<id>`, where `<id>` is the value's ID, or as
            #   `anthropic:unknown` if it has no ID. You can filter on these labels. Null unless
            #   a tag is in `group_by[]`.
            #
            #   @return [Hash{Symbol=>Hash{Symbol=>String, nil}}, nil]
            required :tags,
                     Anthropic::Internal::Type::HashOf[Anthropic::Internal::Type::HashOf[String, nil?: true]],
                     nil?: true

            # @!attribute token_type
            #   Token type when `cost_type` is `tokens`; null otherwise.
            #
            #   @return [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsTokenType, nil]
            required :token_type,
                     enum: -> { Anthropic::Beta::Organization::BetaAnalyticsTokenType },
                     nil?: true

            # @!attribute user_profile_id
            #   User profile the usage was attributed to, as a tagged `uprof_` ID. Populated
            #   only when `user_profile_id` is in `group_by[]`; null for usage that named no
            #   profile.
            #
            #   @return [String, nil]
            required :user_profile_id, String, nil?: true

            # @!attribute workspace_id
            #   Workspace the usage occurred in, as a tagged workspace ID, including a Claude
            #   Platform organization's default workspace. Populated only when `workspace_id` is
            #   in `group_by[]`; null for usage in a Claude Enterprise organization's default
            #   workspace, which is its only workspace.
            #
            #   @return [String, nil]
            required :workspace_id, String, nil?: true

            # @!method initialize(actor:, actor_type:, agent_id:, api_key_id:, claude_project_id:, claude_tag_category:, claude_tag_user_id:, context_window:, cost_type:, deployment_id:, environment_id:, inference_geo:, model:, organization_id:, product:, rbac_group_id:, service_tier:, session_id:, slack_channel_id:, speed:, tags:, token_type:, user_profile_id:, workspace_id:)
            #   The dimension values one cost row is broken out by, including `cost_type` and
            #   `token_type`.
            #
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Organization::Analytics::BetaAnalyticsCostGroup} for
            #   more details.
            #
            #   @param actor [Anthropic::Models::Beta::Organization::BetaAnalyticsReportUserActor, Anthropic::Models::Beta::Organization::BetaAnalyticsServiceAccountActor, Anthropic::Models::Beta::Organization::BetaAnalyticsFederatedActor, Anthropic::Models::Beta::Organization::BetaAnalyticsAPIActor, nil] The identity the usage is attributed to: the user if one is attributed, else…
            #
            #   @param actor_type [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsActorType, nil] Kind of identity the usage is attributed to; matches `actor.type` when `actor`…
            #
            #   @param agent_id [String, nil] Claude Managed Agents agent whose session incurred the usage.
            #
            #   @param api_key_id [String, nil] API key that authenticated the requests, as a tagged API key ID, whichever…
            #
            #   @param claude_project_id [String, nil] claude.ai Project the usage ran in, as its Project ID (for example…
            #
            #   @param claude_tag_category [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsClaudeTagCategory, nil] Claude Tag (Claude in Slack) spend category: `engaged` (a person addressed…
            #
            #   @param claude_tag_user_id [String, nil] Slack user ID (for example `U0123ABCDEF`) of the member the Claude Tag (Claude…
            #
            #   @param context_window [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsContextWindow, nil] Context-window pricing tier of the usage or cost.
            #
            #   @param cost_type [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsGroupedCostType, nil] Cost component breakdown; null when returning the combined total.
            #
            #   @param deployment_id [String, nil] Deployment that started the Claude Managed Agents session.
            #
            #   @param environment_id [String, nil] Claude Managed Agents environment the session ran in.
            #
            #   @param inference_geo [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsUsageCostInferenceGeo, nil] Inference region of the usage or cost.
            #
            #   @param model [String, nil] Model that produced the usage or cost, as a model name in the form the…
            #
            #   @param organization_id [String, nil] UUID of the child organization the usage belongs to, on a parent organization's…
            #
            #   @param product [String, nil] Product surface that produced the usage or cost.
            #
            #   @param rbac_group_id [String, nil] RBAC group (team) the usage is attributed to, in the public tagged…
            #
            #   @param service_tier [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsServiceTier, nil] Service tier the usage was served at.
            #
            #   @param session_id [String, nil] Claude Managed Agents session that incurred the usage.
            #
            #   @param slack_channel_id [String, nil] Slack channel the usage originated from.
            #
            #   @param speed [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsSpeed, nil] Inference speed mode of the usage or cost: `fast` or `standard`.
            #
            #   @param tags [Hash{Symbol=>Hash{Symbol=>String, nil}}, nil] The row's value for each tag in `group_by[]`, under its namespace, as in…
            #
            #   @param token_type [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsTokenType, nil] Token type when `cost_type` is `tokens`; null otherwise.
            #
            #   @param user_profile_id [String, nil] User profile the usage was attributed to, as a tagged `uprof_` ID.
            #
            #   @param workspace_id [String, nil] Workspace the usage occurred in, as a tagged workspace ID, including a Claude…
          end
        end
      end
    end
  end
end
