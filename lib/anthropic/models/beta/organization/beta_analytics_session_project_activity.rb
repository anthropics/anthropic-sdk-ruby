# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaAnalyticsSessionProjectActivity < Anthropic::Internal::Type::BaseModel
          # @!attribute attributed_list_price
          #   List-price (rate-card) value of the requests sessions made in this project, as a
          #   decimal string in the minor unit of `currency`. Undiscounted, and it does not
          #   tie to billed spend. Null under the same conditions as
          #   `estimated_overage_spend`.
          #
          #   @return [String, nil]
          required :attributed_list_price, String, nil?: true

          # @!attribute created_at
          #   Project creation timestamp in RFC 3339 format. Null if no creation was recorded.
          #
          #   @return [Time, nil]
          required :created_at, Time, nil?: true

          # @!attribute created_by
          #   User who created the project. Null if no creation was recorded, or if the
          #   creator's account no longer exists.
          #
          #   @return [Anthropic::Models::Beta::Organization::BetaAnalyticsProjectCreatorActor, nil]
          required :created_by,
                   -> {
                     Anthropic::Beta::Organization::BetaAnalyticsProjectCreatorActor
                   },
                   nil?: true

          # @!attribute currency
          #   Currency for this row's monetary fields (`estimated_overage_spend` and
          #   `attributed_list_price`), as an uppercase ISO-4217 code. Always "USD" when
          #   either amount is populated; null whenever both amounts are null.
          #
          #   @return [String, nil]
          required :currency, String, nil?: true

          # @!attribute distinct_session_count
          #   Number of sessions (the project chat or a thread) that made at least one request
          #   to Claude. A failed or cancelled request counts only if its list price is above
          #   zero. Null on aggregated rows where a distinct count cannot be computed.
          #
          #   @return [Integer, nil]
          required :distinct_session_count, Integer, nil?: true

          # @!attribute distinct_user_count
          #   Number of distinct users with activity in the project on the requested day, or,
          #   in date-range mode, over the requested window — recomputed as an exact distinct
          #   count over the window's per-member daily rows, never a sum of per-day values. A
          #   user has activity if they sent a message, or if a session or routine they
          #   started made a request to Claude. A failed or cancelled request counts only if
          #   its list price is above zero.
          #
          #   @return [Integer]
          required :distinct_user_count, Integer

          # @!attribute estimated_overage_spend
          #   Estimated overage spend attributed to this project, as a decimal string in the
          #   minor unit of `currency` (cents for USD): an allocation of each member's daily
          #   post-discount, pre-credit metered overage spend on each product these sessions
          #   billed under, across that member's projects, in proportion to the list price of
          #   the requests their sessions made in each. Usage outside a project is not
          #   represented. An estimate, not a billing number. Null when spend reporting is not
          #   enabled for this organization or spend data is temporarily unavailable.
          #   Date-range rollup mode returns the window's sum.
          #
          #   @return [String, nil]
          required :estimated_overage_spend, String, nil?: true

          # @!attribute message_count
          #   Number of messages users sent in the project on the requested day
          #
          #   @return [Integer]
          required :message_count, Integer

          # @!attribute project_id
          #   Tagged project identifier (e.g. `chan_...`)
          #
          #   @return [String]
          required :project_id, String

          # @!attribute project_name
          #   Name a member gave the project. Null when there is no name to show: the project
          #   has no name, is private, is deleted, or cannot be resolved.
          #
          #   @return [String, nil]
          required :project_name, String, nil?: true

          # @!attribute project_status
          #   State of the project now, not on the requested day. `active` or `archived`, or
          #   null when the project is deleted or cannot be resolved. More values may be
          #   added.
          #
          #   @return [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsSessionProjectStatus, nil]
          required :project_status,
                   enum: -> { Anthropic::Beta::Organization::BetaAnalyticsSessionProjectStatus },
                   nil?: true

          # @!attribute product
          #   Product the project's usage bills under for its whole life, set when the project
          #   is created: `claude_code` or `chat_cowork_unified` (Chat and Cowork unified).
          #   Omitted when the product is not known. More values may be added. Not a
          #   `group_by[]` or `filter[]` dimension here.
          #
          #   @return [String, nil]
          optional :product, String, nil?: true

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

          # @!attribute user_id
          #   Tagged user identifier (e.g. `user_...`). Present only when the request grouped
          #   by `user_id`.
          #
          #   @return [String, nil]
          optional :user_id, String, nil?: true

          # @!method initialize(attributed_list_price:, created_at:, created_by:, currency:, distinct_session_count:, distinct_user_count:, estimated_overage_spend:, message_count:, project_id:, project_name:, project_status:, product: nil, rbac_group_id: nil, rbac_group_name: nil, user_id: nil)
          #   Per-project activity data for a given day, for projects in the new projects
          #   experience.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::BetaAnalyticsSessionProjectActivity} for
          #   more details.
          #
          #   @param attributed_list_price [String, nil] List-price (rate-card) value of the requests sessions made in this project, as a
          #
          #   @param created_at [Time, nil] Project creation timestamp in RFC 3339 format. Null if no creation was recorded.
          #
          #   @param created_by [Anthropic::Models::Beta::Organization::BetaAnalyticsProjectCreatorActor, nil] User who created the project. Null if no creation was recorded, or if the creato
          #
          #   @param currency [String, nil] Currency for this row's monetary fields (`estimated_overage_spend` and
          #
          #   @param distinct_session_count [Integer, nil] Number of sessions (the project chat or a thread) that made at least one request
          #
          #   @param distinct_user_count [Integer] Number of distinct users with activity in the project on the requested day, or,
          #
          #   @param estimated_overage_spend [String, nil] Estimated overage spend attributed to this project, as a decimal string in the m
          #
          #   @param message_count [Integer] Number of messages users sent in the project on the requested day
          #
          #   @param project_id [String] Tagged project identifier (e.g. `chan_...`)
          #
          #   @param project_name [String, nil] Name a member gave the project. Null when there is no name to show: the project
          #
          #   @param project_status [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsSessionProjectStatus, nil] State of the project now, not on the requested day. `active` or `archived`, or n
          #
          #   @param product [String, nil] Product the project's usage bills under for its whole life, set when the project
          #
          #   @param rbac_group_id [String, nil] Tagged RBAC group identifier (`rbac_group_...`), matching the spend-limits API s
          #
          #   @param rbac_group_name [String, nil] Resolved RBAC group display name, alongside `rbac_group_id` when name resolution
          #
          #   @param user_id [String, nil] Tagged user identifier (e.g. `user_...`). Present only when the request grouped
        end
      end
    end
  end
end
