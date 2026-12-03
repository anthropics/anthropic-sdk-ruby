# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Organization
        class Analytics
          class Projects
            # Get per-project activity for a given day, with cursor-based pagination.
            #
            # Returns activity metrics for each project in the new projects experience, sorted
            # by project ID. Classic projects are reported by `/apps/chat/projects` instead.
            # Use `group_by[]` to break projects out per member or per RBAC group, and
            # `filter[]` to scope results; the parameter descriptions list the supported
            # dimensions. Available to organizations on a Claude Enterprise plan that have
            # these projects turned on; other organizations get a 404. Requires an API key
            # with the `read:analytics` scope.
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Organization::Analytics::ProjectListParams} for more
            # details.
            #
            # @overload list(date: nil, ending_date: nil, filter: nil, group_by: nil, limit: nil, order: nil, order_by: nil, page: nil, starting_date: nil, request_options: {})
            #
            # @param date [Date, nil] UTC date in YYYY-MM-DD format. The day to get project activity for. Data is typi
            #
            # @param ending_date [Date, nil] UTC date in YYYY-MM-DD format. End of the date range (exclusive); only valid wit
            #
            # @param filter [Array<String>, nil] Filters as `dimension:value`, e.g. `filter[]=rbac_group_id:{id}`. Repeat the par
            #
            # @param group_by [Array<Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsSessionProjectGroupBy>, nil] Dimensions to break results out by (e.g. `group_by[]=user_id`). Supported on thi
            #
            # @param limit [Integer, nil] Number of results per page (1-1000, default 100).
            #
            # @param order [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsOrder, nil] Sort direction: `asc` or `desc`. Defaults to `asc` for the endpoint's sort colum
            #
            # @param order_by [String, nil] Sort field. Restricted to the endpoint's sort column plus its rankable metrics (
            #
            # @param page [String, nil] Opaque cursor from a previous response's `next_page` field.
            #
            # @param starting_date [Date, nil] UTC date in YYYY-MM-DD format. Start of a date range (inclusive). Enables rollup
            #
            # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Beta::Organization::BetaAnalyticsSessionProjectActivity>]
            #
            # @see Anthropic::Models::Beta::Organization::Analytics::ProjectListParams
            def list(params = {})
              parsed, options = Anthropic::Beta::Organization::Analytics::ProjectListParams.dump_request(params)
              query = Anthropic::Internal::Util.encode_query_params(parsed)
              @client.request(
                qualifiers: {beta: "true"},
                span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_ANALYTICS_PROJECTS_LIST,
                span_route: "/v1/organizations/analytics/projects",
                span_query: %w[date ending_date filter group_by limit order order_by page starting_date],
                method: :get,
                path: "v1/organizations/analytics/projects",
                query: query,
                page: Anthropic::Internal::PageCursor,
                model: Anthropic::Beta::Organization::BetaAnalyticsSessionProjectActivity,
                options: options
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
