# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaAnalyticsUserActivity < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaAnalyticsUserActivity,
                Anthropic::Internal::AnyHash
              )
            end

          # Claude.ai activity metrics for a single user on a given day.
          sig do
            returns(Anthropic::Beta::Organization::BetaAnalyticsChatMetrics)
          end
          attr_reader :chat_metrics

          sig do
            params(
              chat_metrics:
                Anthropic::Beta::Organization::BetaAnalyticsChatMetrics::OrHash
            ).void
          end
          attr_writer :chat_metrics

          # Number of the user's requests to Claude models that ran under a tag, across all
          # products. A request in a project counts if the project has a tag. Any other
          # request counts if its chat or session has one. A recent day's count can still
          # grow. Null if tags aren't available to the organization, the date range is over
          # 31 days, rows are grouped, the request filters by `rbac_group_id` or
          # `project_id`, or the counts can't be read.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :claude_apps_tagged_request_count

          # Claude Code activity metrics for a single user on a given day.
          sig do
            returns(
              Anthropic::Beta::Organization::BetaAnalyticsClaudeCodeMetrics
            )
          end
          attr_reader :claude_code_metrics

          sig do
            params(
              claude_code_metrics:
                Anthropic::Beta::Organization::BetaAnalyticsClaudeCodeMetrics::OrHash
            ).void
          end
          attr_writer :claude_code_metrics

          # Number of completed connector file downloads by the user, into any product. File
          # content that a connector takes or returns inside a tool call does not count,
          # which leaves out the Google Drive, Gmail and Microsoft 365 connectors. A
          # transfer on a day when the user had no other activity is not reported. Null if
          # the organization has a customer-managed encryption key, on a row filtered by
          # project, when no covered day was measured, and when the value cannot be read for
          # the request. Counted from 2026-12-14; a date range that starts earlier covers
          # only the days since.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :connector_file_download_count

          # Number of completed connector file uploads by the user, from any product. File
          # content that a connector takes or returns inside a tool call does not count,
          # which leaves out the Google Drive, Gmail and Microsoft 365 connectors. A
          # transfer on a day when the user had no other activity is not reported. Null if
          # the organization has a customer-managed encryption key, on a row filtered by
          # project, when no covered day was measured, and when the value cannot be read for
          # the request. Counted from 2026-12-14; a date range that starts earlier covers
          # only the days since.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :connector_file_upload_count

          # Cowork activity metrics for a single user on a given day.
          sig do
            returns(Anthropic::Beta::Organization::BetaAnalyticsCoworkMetrics)
          end
          attr_reader :cowork_metrics

          sig do
            params(
              cowork_metrics:
                Anthropic::Beta::Organization::BetaAnalyticsCoworkMetrics::OrHash
            ).void
          end
          attr_writer :cowork_metrics

          # Claude Design activity metrics for a single user on a given day.
          sig do
            returns(Anthropic::Beta::Organization::BetaAnalyticsDesignMetrics)
          end
          attr_reader :design_metrics

          sig do
            params(
              design_metrics:
                Anthropic::Beta::Organization::BetaAnalyticsDesignMetrics::OrHash
            ).void
          end
          attr_writer :design_metrics

          # Number of distinct active users represented by this row. Only set for grouped
          # rollups (`group_by[]`); null for per-user rows. In date-range mode, recomputed
          # as an exact distinct count of the group's active members over the requested
          # window, never a sum of per-day values.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :distinct_user_count

          # Office Agent activity metrics for a single user on a given day, broken out by
          # Office product.
          sig do
            returns(Anthropic::Beta::Organization::BetaAnalyticsOfficeMetrics)
          end
          attr_reader :office_metrics

          sig do
            params(
              office_metrics:
                Anthropic::Beta::Organization::BetaAnalyticsOfficeMetrics::OrHash
            ).void
          end
          attr_writer :office_metrics

          # Claude Science activity metrics for a single user on a given day.
          sig do
            returns(Anthropic::Beta::Organization::BetaAnalyticsScienceMetrics)
          end
          attr_reader :science_metrics

          sig do
            params(
              science_metrics:
                Anthropic::Beta::Organization::BetaAnalyticsScienceMetrics::OrHash
            ).void
          end
          attr_writer :science_metrics

          # The user this row describes. Null on rows aggregated across users.
          sig do
            returns(T.nilable(Anthropic::Beta::Organization::BetaAnalyticsUser))
          end
          attr_reader :user

          sig do
            params(
              user:
                T.nilable(
                  Anthropic::Beta::Organization::BetaAnalyticsUser::OrHash
                )
            ).void
          end
          attr_writer :user

          # Number of web searches performed
          sig { returns(Integer) }
          attr_accessor :web_search_count

          # Activity recorded while the member had Chat and Cowork unified (Cowork's
          # features inside claude.ai chat) turned on, split into `chat` (chat activity) and
          # `sessions` (Cowork activity). Omitted from the response where Chat and Cowork
          # unified is not available.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Organization::BetaAnalyticsChatCoworkUnifiedMetrics
              )
            )
          end
          attr_reader :chat_cowork_unified_metrics

          sig do
            params(
              chat_cowork_unified_metrics:
                T.nilable(
                  Anthropic::Beta::Organization::BetaAnalyticsChatCoworkUnifiedMetrics::OrHash
                )
            ).void
          end
          attr_writer :chat_cowork_unified_metrics

          # Claude Tag activity in Slack by a user who has linked a Claude account. Activity
          # by Slack users who have not linked an account appears only in the `/summaries`
          # Claude Tag counts, so these rows do not add up to those counts. Omitted from the
          # response on deployments that do not offer Claude Tag reporting.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Organization::BetaAnalyticsClaudeTagMetrics
              )
            )
          end
          attr_reader :claude_tag_metrics

          sig do
            params(
              claude_tag_metrics:
                T.nilable(
                  Anthropic::Beta::Organization::BetaAnalyticsClaudeTagMetrics::OrHash
                )
            ).void
          end
          attr_writer :claude_tag_metrics

          # Most recent UTC day (YYYY-MM-DD) on which the user had any counted activity,
          # within the requested window: equal to the requested `date` in single-day mode,
          # and to the latest active day from `starting_date` (inclusive) to `ending_date`
          # (exclusive) in date-range rollup mode — never a day earlier than the window
          # start. On filtered requests (`filter[]`) only days matching the filter count:
          # with `filter[]=rbac_group_id:{id}` it is the last day the user was active while
          # a member of that group, consistent with the row's other metrics. On grouped
          # (`group_by[]`) rows it is the latest day any member of the group was active (the
          # requested `date` in single-day mode). Omitted from the response while
          # last-activity reporting is not enabled for this organization.
          sig { returns(T.nilable(Date)) }
          attr_accessor :last_activity_date

          # Tagged RBAC group identifier (`rbac_group_...`), matching the spend-limits API
          # spelling. Present only when the request grouped by `rbac_group_id`.
          sig { returns(T.nilable(String)) }
          attr_accessor :rbac_group_id

          # Resolved RBAC group display name, alongside `rbac_group_id` when name resolution
          # is available. Null if the group has been deleted or its name could not be
          # resolved; `rbac_group_id` remains the stable key.
          sig { returns(T.nilable(String)) }
          attr_accessor :rbac_group_name

          # Per-user activity data for a given day.
          sig do
            params(
              chat_metrics:
                Anthropic::Beta::Organization::BetaAnalyticsChatMetrics::OrHash,
              claude_apps_tagged_request_count: T.nilable(Integer),
              claude_code_metrics:
                Anthropic::Beta::Organization::BetaAnalyticsClaudeCodeMetrics::OrHash,
              connector_file_download_count: T.nilable(Integer),
              connector_file_upload_count: T.nilable(Integer),
              cowork_metrics:
                Anthropic::Beta::Organization::BetaAnalyticsCoworkMetrics::OrHash,
              design_metrics:
                Anthropic::Beta::Organization::BetaAnalyticsDesignMetrics::OrHash,
              distinct_user_count: T.nilable(Integer),
              office_metrics:
                Anthropic::Beta::Organization::BetaAnalyticsOfficeMetrics::OrHash,
              science_metrics:
                Anthropic::Beta::Organization::BetaAnalyticsScienceMetrics::OrHash,
              user:
                T.nilable(
                  Anthropic::Beta::Organization::BetaAnalyticsUser::OrHash
                ),
              web_search_count: Integer,
              chat_cowork_unified_metrics:
                T.nilable(
                  Anthropic::Beta::Organization::BetaAnalyticsChatCoworkUnifiedMetrics::OrHash
                ),
              claude_tag_metrics:
                T.nilable(
                  Anthropic::Beta::Organization::BetaAnalyticsClaudeTagMetrics::OrHash
                ),
              last_activity_date: T.nilable(Date),
              rbac_group_id: T.nilable(String),
              rbac_group_name: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # Claude.ai activity metrics for a single user on a given day.
            chat_metrics:,
            # Number of the user's requests to Claude models that ran under a tag, across all
            # products. A request in a project counts if the project has a tag. Any other
            # request counts if its chat or session has one. A recent day's count can still
            # grow. Null if tags aren't available to the organization, the date range is over
            # 31 days, rows are grouped, the request filters by `rbac_group_id` or
            # `project_id`, or the counts can't be read.
            claude_apps_tagged_request_count:,
            # Claude Code activity metrics for a single user on a given day.
            claude_code_metrics:,
            # Number of completed connector file downloads by the user, into any product. File
            # content that a connector takes or returns inside a tool call does not count,
            # which leaves out the Google Drive, Gmail and Microsoft 365 connectors. A
            # transfer on a day when the user had no other activity is not reported. Null if
            # the organization has a customer-managed encryption key, on a row filtered by
            # project, when no covered day was measured, and when the value cannot be read for
            # the request. Counted from 2026-12-14; a date range that starts earlier covers
            # only the days since.
            connector_file_download_count:,
            # Number of completed connector file uploads by the user, from any product. File
            # content that a connector takes or returns inside a tool call does not count,
            # which leaves out the Google Drive, Gmail and Microsoft 365 connectors. A
            # transfer on a day when the user had no other activity is not reported. Null if
            # the organization has a customer-managed encryption key, on a row filtered by
            # project, when no covered day was measured, and when the value cannot be read for
            # the request. Counted from 2026-12-14; a date range that starts earlier covers
            # only the days since.
            connector_file_upload_count:,
            # Cowork activity metrics for a single user on a given day.
            cowork_metrics:,
            # Claude Design activity metrics for a single user on a given day.
            design_metrics:,
            # Number of distinct active users represented by this row. Only set for grouped
            # rollups (`group_by[]`); null for per-user rows. In date-range mode, recomputed
            # as an exact distinct count of the group's active members over the requested
            # window, never a sum of per-day values.
            distinct_user_count:,
            # Office Agent activity metrics for a single user on a given day, broken out by
            # Office product.
            office_metrics:,
            # Claude Science activity metrics for a single user on a given day.
            science_metrics:,
            # The user this row describes. Null on rows aggregated across users.
            user:,
            # Number of web searches performed
            web_search_count:,
            # Activity recorded while the member had Chat and Cowork unified (Cowork's
            # features inside claude.ai chat) turned on, split into `chat` (chat activity) and
            # `sessions` (Cowork activity). Omitted from the response where Chat and Cowork
            # unified is not available.
            chat_cowork_unified_metrics: nil,
            # Claude Tag activity in Slack by a user who has linked a Claude account. Activity
            # by Slack users who have not linked an account appears only in the `/summaries`
            # Claude Tag counts, so these rows do not add up to those counts. Omitted from the
            # response on deployments that do not offer Claude Tag reporting.
            claude_tag_metrics: nil,
            # Most recent UTC day (YYYY-MM-DD) on which the user had any counted activity,
            # within the requested window: equal to the requested `date` in single-day mode,
            # and to the latest active day from `starting_date` (inclusive) to `ending_date`
            # (exclusive) in date-range rollup mode — never a day earlier than the window
            # start. On filtered requests (`filter[]`) only days matching the filter count:
            # with `filter[]=rbac_group_id:{id}` it is the last day the user was active while
            # a member of that group, consistent with the row's other metrics. On grouped
            # (`group_by[]`) rows it is the latest day any member of the group was active (the
            # requested `date` in single-day mode). Omitted from the response while
            # last-activity reporting is not enabled for this organization.
            last_activity_date: nil,
            # Tagged RBAC group identifier (`rbac_group_...`), matching the spend-limits API
            # spelling. Present only when the request grouped by `rbac_group_id`.
            rbac_group_id: nil,
            # Resolved RBAC group display name, alongside `rbac_group_id` when name resolution
            # is available. Null if the group has been deleted or its name could not be
            # resolved; `rbac_group_id` remains the stable key.
            rbac_group_name: nil
          )
          end

          sig do
            override.returns(
              {
                chat_metrics:
                  Anthropic::Beta::Organization::BetaAnalyticsChatMetrics,
                claude_apps_tagged_request_count: T.nilable(Integer),
                claude_code_metrics:
                  Anthropic::Beta::Organization::BetaAnalyticsClaudeCodeMetrics,
                connector_file_download_count: T.nilable(Integer),
                connector_file_upload_count: T.nilable(Integer),
                cowork_metrics:
                  Anthropic::Beta::Organization::BetaAnalyticsCoworkMetrics,
                design_metrics:
                  Anthropic::Beta::Organization::BetaAnalyticsDesignMetrics,
                distinct_user_count: T.nilable(Integer),
                office_metrics:
                  Anthropic::Beta::Organization::BetaAnalyticsOfficeMetrics,
                science_metrics:
                  Anthropic::Beta::Organization::BetaAnalyticsScienceMetrics,
                user:
                  T.nilable(Anthropic::Beta::Organization::BetaAnalyticsUser),
                web_search_count: Integer,
                chat_cowork_unified_metrics:
                  T.nilable(
                    Anthropic::Beta::Organization::BetaAnalyticsChatCoworkUnifiedMetrics
                  ),
                claude_tag_metrics:
                  T.nilable(
                    Anthropic::Beta::Organization::BetaAnalyticsClaudeTagMetrics
                  ),
                last_activity_date: T.nilable(Date),
                rbac_group_id: T.nilable(String),
                rbac_group_name: T.nilable(String)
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
