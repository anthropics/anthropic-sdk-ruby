# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaAnalyticsUserActivity < Anthropic::Internal::Type::BaseModel
          # @!attribute chat_metrics
          #   Claude.ai activity metrics for a single user on a given day.
          #
          #   @return [Anthropic::Models::Beta::Organization::BetaAnalyticsChatMetrics]
          required :chat_metrics, -> { Anthropic::Beta::Organization::BetaAnalyticsChatMetrics }

          # @!attribute claude_apps_tagged_request_count
          #   Number of the user's requests to Claude models that ran under a tag, across all
          #   products. A request in a project counts if the project has a tag. Any other
          #   request counts if its chat or session has one. A recent day's count can still
          #   grow. Null if tags aren't available to the organization, the date range is over
          #   31 days, rows are grouped, the request filters by `rbac_group_id` or
          #   `project_id`, or the counts can't be read.
          #
          #   @return [Integer, nil]
          required :claude_apps_tagged_request_count, Integer, nil?: true

          # @!attribute claude_code_metrics
          #   Claude Code activity metrics for a single user on a given day.
          #
          #   @return [Anthropic::Models::Beta::Organization::BetaAnalyticsClaudeCodeMetrics]
          required :claude_code_metrics, -> { Anthropic::Beta::Organization::BetaAnalyticsClaudeCodeMetrics }

          # @!attribute connector_file_download_count
          #   Number of completed connector file downloads by the user, into any product. File
          #   content that a connector takes or returns inside a tool call does not count,
          #   which leaves out the Google Drive, Gmail and Microsoft 365 connectors. A
          #   transfer on a day when the user had no other activity is not reported. Null if
          #   the organization has a customer-managed encryption key, on a row filtered by
          #   project, when no covered day was measured, and when the value cannot be read for
          #   the request. Counted from 2026-12-14; a date range that starts earlier covers
          #   only the days since.
          #
          #   @return [Integer, nil]
          required :connector_file_download_count, Integer, nil?: true

          # @!attribute connector_file_upload_count
          #   Number of completed connector file uploads by the user, from any product. File
          #   content that a connector takes or returns inside a tool call does not count,
          #   which leaves out the Google Drive, Gmail and Microsoft 365 connectors. A
          #   transfer on a day when the user had no other activity is not reported. Null if
          #   the organization has a customer-managed encryption key, on a row filtered by
          #   project, when no covered day was measured, and when the value cannot be read for
          #   the request. Counted from 2026-12-14; a date range that starts earlier covers
          #   only the days since.
          #
          #   @return [Integer, nil]
          required :connector_file_upload_count, Integer, nil?: true

          # @!attribute cowork_metrics
          #   Cowork activity metrics for a single user on a given day.
          #
          #   @return [Anthropic::Models::Beta::Organization::BetaAnalyticsCoworkMetrics]
          required :cowork_metrics, -> { Anthropic::Beta::Organization::BetaAnalyticsCoworkMetrics }

          # @!attribute design_metrics
          #   Claude Design activity metrics for a single user on a given day.
          #
          #   @return [Anthropic::Models::Beta::Organization::BetaAnalyticsDesignMetrics]
          required :design_metrics, -> { Anthropic::Beta::Organization::BetaAnalyticsDesignMetrics }

          # @!attribute distinct_user_count
          #   Number of distinct active users represented by this row. Only set for grouped
          #   rollups (`group_by[]`); null for per-user rows. In date-range mode, recomputed
          #   as an exact distinct count of the group's active members over the requested
          #   window, never a sum of per-day values.
          #
          #   @return [Integer, nil]
          required :distinct_user_count, Integer, nil?: true

          # @!attribute office_metrics
          #   Office Agent activity metrics for a single user on a given day, broken out by
          #   Office product.
          #
          #   @return [Anthropic::Models::Beta::Organization::BetaAnalyticsOfficeMetrics]
          required :office_metrics, -> { Anthropic::Beta::Organization::BetaAnalyticsOfficeMetrics }

          # @!attribute science_metrics
          #   Claude Science activity metrics for a single user on a given day.
          #
          #   @return [Anthropic::Models::Beta::Organization::BetaAnalyticsScienceMetrics]
          required :science_metrics, -> { Anthropic::Beta::Organization::BetaAnalyticsScienceMetrics }

          # @!attribute user
          #   The user this row describes. Null on rows aggregated across users.
          #
          #   @return [Anthropic::Models::Beta::Organization::BetaAnalyticsUser, nil]
          required :user, -> { Anthropic::Beta::Organization::BetaAnalyticsUser }, nil?: true

          # @!attribute web_search_count
          #   Number of web searches performed
          #
          #   @return [Integer]
          required :web_search_count, Integer

          # @!attribute chat_cowork_unified_metrics
          #   Activity recorded while the member had Chat and Cowork unified (Cowork's
          #   features inside claude.ai chat) turned on, split into `chat` (chat activity) and
          #   `sessions` (Cowork activity). Omitted from the response where Chat and Cowork
          #   unified is not available.
          #
          #   @return [Anthropic::Models::Beta::Organization::BetaAnalyticsChatCoworkUnifiedMetrics, nil]
          optional :chat_cowork_unified_metrics,
                   -> { Anthropic::Beta::Organization::BetaAnalyticsChatCoworkUnifiedMetrics },
                   nil?: true

          # @!attribute claude_tag_metrics
          #   Claude Tag activity in Slack by a user who has linked a Claude account. Activity
          #   by Slack users who have not linked an account appears only in the `/summaries`
          #   Claude Tag counts, so these rows do not add up to those counts. Omitted from the
          #   response on deployments that do not offer Claude Tag reporting.
          #
          #   @return [Anthropic::Models::Beta::Organization::BetaAnalyticsClaudeTagMetrics, nil]
          optional :claude_tag_metrics,
                   -> { Anthropic::Beta::Organization::BetaAnalyticsClaudeTagMetrics },
                   nil?: true

          # @!attribute last_activity_date
          #   Most recent UTC day (YYYY-MM-DD) on which the user had any counted activity,
          #   within the requested window: equal to the requested `date` in single-day mode,
          #   and to the latest active day from `starting_date` (inclusive) to `ending_date`
          #   (exclusive) in date-range rollup mode — never a day earlier than the window
          #   start. On filtered requests (`filter[]`) only days matching the filter count:
          #   with `filter[]=rbac_group_id:{id}` it is the last day the user was active while
          #   a member of that group, consistent with the row's other metrics. On grouped
          #   (`group_by[]`) rows it is the latest day any member of the group was active (the
          #   requested `date` in single-day mode). Omitted from the response while
          #   last-activity reporting is not enabled for this organization.
          #
          #   @return [Date, nil]
          optional :last_activity_date, Date, nil?: true

          # @!attribute rbac_group_id
          #   Tagged RBAC group identifier (`rbac_group_...`), matching the spend-limits API
          #   spelling. Present only when the request grouped by `rbac_group_id`.
          #
          #   @return [String, nil]
          optional :rbac_group_id, String, nil?: true

          # @!attribute rbac_group_name
          #   Resolved RBAC group display name, alongside `rbac_group_id` when name resolution
          #   is available. Null if the group has been deleted or its name could not be
          #   resolved; `rbac_group_id` remains the stable key.
          #
          #   @return [String, nil]
          optional :rbac_group_name, String, nil?: true

          # @!method initialize(chat_metrics:, claude_apps_tagged_request_count:, claude_code_metrics:, connector_file_download_count:, connector_file_upload_count:, cowork_metrics:, design_metrics:, distinct_user_count:, office_metrics:, science_metrics:, user:, web_search_count:, chat_cowork_unified_metrics: nil, claude_tag_metrics: nil, last_activity_date: nil, rbac_group_id: nil, rbac_group_name: nil)
          #   Per-user activity data for a given day.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::BetaAnalyticsUserActivity} for more
          #   details.
          #
          #   @param chat_metrics [Anthropic::Models::Beta::Organization::BetaAnalyticsChatMetrics] Claude.ai activity metrics for a single user on a given day.
          #
          #   @param claude_apps_tagged_request_count [Integer, nil] Number of the user's requests to Claude models that ran under a tag, across all…
          #
          #   @param claude_code_metrics [Anthropic::Models::Beta::Organization::BetaAnalyticsClaudeCodeMetrics] Claude Code activity metrics for a single user on a given day.
          #
          #   @param connector_file_download_count [Integer, nil] Number of completed connector file downloads by the user, into any product.
          #
          #   @param connector_file_upload_count [Integer, nil] Number of completed connector file uploads by the user, from any product.
          #
          #   @param cowork_metrics [Anthropic::Models::Beta::Organization::BetaAnalyticsCoworkMetrics] Cowork activity metrics for a single user on a given day.
          #
          #   @param design_metrics [Anthropic::Models::Beta::Organization::BetaAnalyticsDesignMetrics] Claude Design activity metrics for a single user on a given day.
          #
          #   @param distinct_user_count [Integer, nil] Number of distinct active users represented by this row.
          #
          #   @param office_metrics [Anthropic::Models::Beta::Organization::BetaAnalyticsOfficeMetrics] Office Agent activity metrics for a single user on a given day, broken out by…
          #
          #   @param science_metrics [Anthropic::Models::Beta::Organization::BetaAnalyticsScienceMetrics] Claude Science activity metrics for a single user on a given day.
          #
          #   @param user [Anthropic::Models::Beta::Organization::BetaAnalyticsUser, nil] The user this row describes. Null on rows aggregated across users.
          #
          #   @param web_search_count [Integer] Number of web searches performed
          #
          #   @param chat_cowork_unified_metrics [Anthropic::Models::Beta::Organization::BetaAnalyticsChatCoworkUnifiedMetrics, nil] Activity recorded while the member had Chat and Cowork unified (Cowork's…
          #
          #   @param claude_tag_metrics [Anthropic::Models::Beta::Organization::BetaAnalyticsClaudeTagMetrics, nil] Claude Tag activity in Slack by a user who has linked a Claude account.
          #
          #   @param last_activity_date [Date, nil] Most recent UTC day (YYYY-MM-DD) on which the user had any counted activity…
          #
          #   @param rbac_group_id [String, nil] Tagged RBAC group identifier (`rbac_group_...`), matching the spend-limits API…
          #
          #   @param rbac_group_name [String, nil] Resolved RBAC group display name, alongside `rbac_group_id` when name…
        end
      end
    end
  end
end
