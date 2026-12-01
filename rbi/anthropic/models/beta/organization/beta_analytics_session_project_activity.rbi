# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaAnalyticsSessionProjectActivity < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaAnalyticsSessionProjectActivity,
                Anthropic::Internal::AnyHash
              )
            end

          # List-price (rate-card) value of the requests sessions made in this project, as a
          # decimal string in the minor unit of `currency`. Undiscounted, and it does not
          # tie to billed spend. Null under the same conditions as
          # `estimated_overage_spend`.
          sig { returns(T.nilable(String)) }
          attr_accessor :attributed_list_price

          # Project creation timestamp in RFC 3339 format. Null if no creation was recorded.
          sig { returns(T.nilable(Time)) }
          attr_accessor :created_at

          # User who created the project. Null if no creation was recorded, or if the
          # creator's account no longer exists.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Organization::BetaAnalyticsProjectCreatorActor
              )
            )
          end
          attr_reader :created_by

          sig do
            params(
              created_by:
                T.nilable(
                  Anthropic::Beta::Organization::BetaAnalyticsProjectCreatorActor::OrHash
                )
            ).void
          end
          attr_writer :created_by

          # Currency for this row's monetary fields (`estimated_overage_spend` and
          # `attributed_list_price`), as an uppercase ISO-4217 code. Always "USD" when
          # either amount is populated; null whenever both amounts are null.
          sig { returns(T.nilable(String)) }
          attr_accessor :currency

          # Number of sessions (the project chat or a thread) that made at least one request
          # to Claude. A failed or cancelled request counts only if its list price is above
          # zero. Null on aggregated rows where a distinct count cannot be computed.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :distinct_session_count

          # Number of distinct users with activity in the project on the requested day, or,
          # in date-range mode, over the requested window — recomputed as an exact distinct
          # count over the window's per-member daily rows, never a sum of per-day values. A
          # user has activity if they sent a message, or if a session or routine they
          # started made a request to Claude. A failed or cancelled request counts only if
          # its list price is above zero.
          sig { returns(Integer) }
          attr_accessor :distinct_user_count

          # Estimated overage spend attributed to this project, as a decimal string in the
          # minor unit of `currency` (cents for USD): an allocation of each member's daily
          # post-discount, pre-credit metered overage spend on each product these sessions
          # billed under, across that member's projects, in proportion to the list price of
          # the requests their sessions made in each. Usage outside a project is not
          # represented. An estimate, not a billing number. Null when spend reporting is not
          # enabled for this organization or spend data is temporarily unavailable.
          # Date-range rollup mode returns the window's sum.
          sig { returns(T.nilable(String)) }
          attr_accessor :estimated_overage_spend

          # Number of messages users sent in the project on the requested day
          sig { returns(Integer) }
          attr_accessor :message_count

          # Tagged project identifier (e.g. `chan_...`)
          sig { returns(String) }
          attr_accessor :project_id

          # Name a member gave the project. Null when there is no name to show: the project
          # has no name, is private, is deleted, or cannot be resolved.
          sig { returns(T.nilable(String)) }
          attr_accessor :project_name

          # State of the project now, not on the requested day. `active` or `archived`, or
          # null when the project is deleted or cannot be resolved. More values may be
          # added.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Organization::BetaAnalyticsSessionProjectStatus::TaggedSymbol
              )
            )
          end
          attr_accessor :project_status

          # Product the project's usage bills under for its whole life, set when the project
          # is created: `claude_code` or `chat_cowork_unified` (Chat and Cowork unified).
          # Omitted when the product is not known. More values may be added. Not a
          # `group_by[]` or `filter[]` dimension here.
          sig { returns(T.nilable(String)) }
          attr_accessor :product

          # Tagged RBAC group identifier (`rbac_group_...`), matching the spend-limits API
          # spelling. Present only when the request grouped by `rbac_group_id`.
          sig { returns(T.nilable(String)) }
          attr_accessor :rbac_group_id

          # Resolved RBAC group display name, alongside `rbac_group_id` when name resolution
          # is available. Null if the group has been deleted or its name could not be
          # resolved; `rbac_group_id` remains the stable key.
          sig { returns(T.nilable(String)) }
          attr_accessor :rbac_group_name

          # Tagged user identifier (e.g. `user_...`). Present only when the request grouped
          # by `user_id`.
          sig { returns(T.nilable(String)) }
          attr_accessor :user_id

          # Per-project activity data for a given day, for projects in the new projects
          # experience.
          sig do
            params(
              attributed_list_price: T.nilable(String),
              created_at: T.nilable(Time),
              created_by:
                T.nilable(
                  Anthropic::Beta::Organization::BetaAnalyticsProjectCreatorActor::OrHash
                ),
              currency: T.nilable(String),
              distinct_session_count: T.nilable(Integer),
              distinct_user_count: Integer,
              estimated_overage_spend: T.nilable(String),
              message_count: Integer,
              project_id: String,
              project_name: T.nilable(String),
              project_status:
                T.nilable(
                  Anthropic::Beta::Organization::BetaAnalyticsSessionProjectStatus::OrSymbol
                ),
              product: T.nilable(String),
              rbac_group_id: T.nilable(String),
              rbac_group_name: T.nilable(String),
              user_id: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # List-price (rate-card) value of the requests sessions made in this project, as a
            # decimal string in the minor unit of `currency`. Undiscounted, and it does not
            # tie to billed spend. Null under the same conditions as
            # `estimated_overage_spend`.
            attributed_list_price:,
            # Project creation timestamp in RFC 3339 format. Null if no creation was recorded.
            created_at:,
            # User who created the project. Null if no creation was recorded, or if the
            # creator's account no longer exists.
            created_by:,
            # Currency for this row's monetary fields (`estimated_overage_spend` and
            # `attributed_list_price`), as an uppercase ISO-4217 code. Always "USD" when
            # either amount is populated; null whenever both amounts are null.
            currency:,
            # Number of sessions (the project chat or a thread) that made at least one request
            # to Claude. A failed or cancelled request counts only if its list price is above
            # zero. Null on aggregated rows where a distinct count cannot be computed.
            distinct_session_count:,
            # Number of distinct users with activity in the project on the requested day, or,
            # in date-range mode, over the requested window — recomputed as an exact distinct
            # count over the window's per-member daily rows, never a sum of per-day values. A
            # user has activity if they sent a message, or if a session or routine they
            # started made a request to Claude. A failed or cancelled request counts only if
            # its list price is above zero.
            distinct_user_count:,
            # Estimated overage spend attributed to this project, as a decimal string in the
            # minor unit of `currency` (cents for USD): an allocation of each member's daily
            # post-discount, pre-credit metered overage spend on each product these sessions
            # billed under, across that member's projects, in proportion to the list price of
            # the requests their sessions made in each. Usage outside a project is not
            # represented. An estimate, not a billing number. Null when spend reporting is not
            # enabled for this organization or spend data is temporarily unavailable.
            # Date-range rollup mode returns the window's sum.
            estimated_overage_spend:,
            # Number of messages users sent in the project on the requested day
            message_count:,
            # Tagged project identifier (e.g. `chan_...`)
            project_id:,
            # Name a member gave the project. Null when there is no name to show: the project
            # has no name, is private, is deleted, or cannot be resolved.
            project_name:,
            # State of the project now, not on the requested day. `active` or `archived`, or
            # null when the project is deleted or cannot be resolved. More values may be
            # added.
            project_status:,
            # Product the project's usage bills under for its whole life, set when the project
            # is created: `claude_code` or `chat_cowork_unified` (Chat and Cowork unified).
            # Omitted when the product is not known. More values may be added. Not a
            # `group_by[]` or `filter[]` dimension here.
            product: nil,
            # Tagged RBAC group identifier (`rbac_group_...`), matching the spend-limits API
            # spelling. Present only when the request grouped by `rbac_group_id`.
            rbac_group_id: nil,
            # Resolved RBAC group display name, alongside `rbac_group_id` when name resolution
            # is available. Null if the group has been deleted or its name could not be
            # resolved; `rbac_group_id` remains the stable key.
            rbac_group_name: nil,
            # Tagged user identifier (e.g. `user_...`). Present only when the request grouped
            # by `user_id`.
            user_id: nil
          )
          end

          sig do
            override.returns(
              {
                attributed_list_price: T.nilable(String),
                created_at: T.nilable(Time),
                created_by:
                  T.nilable(
                    Anthropic::Beta::Organization::BetaAnalyticsProjectCreatorActor
                  ),
                currency: T.nilable(String),
                distinct_session_count: T.nilable(Integer),
                distinct_user_count: Integer,
                estimated_overage_spend: T.nilable(String),
                message_count: Integer,
                project_id: String,
                project_name: T.nilable(String),
                project_status:
                  T.nilable(
                    Anthropic::Beta::Organization::BetaAnalyticsSessionProjectStatus::TaggedSymbol
                  ),
                product: T.nilable(String),
                rbac_group_id: T.nilable(String),
                rbac_group_name: T.nilable(String),
                user_id: T.nilable(String)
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
