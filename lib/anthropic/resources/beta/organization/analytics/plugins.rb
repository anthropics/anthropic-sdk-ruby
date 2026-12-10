# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Organization
        class Analytics
          class Plugins
            # Get per-plugin install + invocation usage for a given day, with pagination.
            #
            # Returns plugin usage metrics for the organization across Claude Code, Cowork,
            # and Chat and Cowork unified (Cowork's features inside claude.ai chat), sorted by
            # plugin name. The `plugin_name` value `third-party` is an aggregate bucket, not a
            # plugin: it collects plugin activity, from any surface, for which the reporting
            # client did not provide a plugin name — so an organization's own plugins can
            # contribute both to their own named rows and to this bucket.
            #
            # The `plugin_name` value `anthropic-skills` is usually not a plugin that members
            # installed. It collects use of skills that the Claude desktop app adds to some of
            # the Cowork and Claude Code sessions it runs, such as Anthropic's built-in skills
            # and skills enabled on a member's account. Skills used in chat or in cloud
            # sessions almost never add to this row. So it can fall even when skill use does
            # not, for example when work moves to chat or cloud sessions after Chat and Cowork
            # unified is turned on.
            #
            # Skill use recorded without any plugin is in no `/plugins` row. `third-party`
            # does not collect it, because that row is for plugins whose name was not
            # provided. Outside those desktop sessions, this can include skills enabled on a
            # member's account. Use `/skills` to track skill use.
            #
            # Use `group_by[]` to break usage out per member, per RBAC group, or per product
            # surface, and `filter[]` to scope results; the parameter descriptions list the
            # supported dimensions. Requires an API key with the `read:analytics` scope.
            # `starting_date` / `ending_date` select range-rollup mode like `/skills`.
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Organization::Analytics::PluginListParams} for more
            # details.
            #
            # @overload list(date: nil, ending_date: nil, filter: nil, group_by: nil, limit: nil, order: nil, order_by: nil, page: nil, starting_date: nil, request_options: {})
            #
            # @param date [Date, nil] UTC date in YYYY-MM-DD format. The day to get plugin usage for. Data is typicall
            #
            # @param ending_date [Date, nil] UTC date in YYYY-MM-DD format. End of the date range (exclusive); only valid wit
            #
            # @param filter [Array<String>, nil] Filters as `dimension:value`, e.g. `filter[]=rbac_group_id:{id}`. Repeat the par
            #
            # @param group_by [Array<Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsPluginGroupBy>, nil] Dimensions to break results out by (e.g. `group_by[]=user_id`). Supported on thi
            #
            # @param limit [Integer, nil] Number of results per page (1-1000, default 100).
            #
            # @param order [Symbol, Anthropic::Models::Beta::Organization::BetaAnalyticsOrder, nil] Sort direction: `asc` or `desc`. Defaults to `asc` for the endpoint's sort colum
            #
            # @param order_by [String, nil] Sort field. Supported on this endpoint: `plugin_name`, `distinct_user_count`,
            #
            # @param page [String, nil] Opaque cursor from a previous response's `next_page` field.
            #
            # @param starting_date [Date, nil] UTC date in YYYY-MM-DD format. Start of a date range (inclusive). Enables rollup
            #
            # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Beta::Organization::BetaAnalyticsPluginActivity>]
            #
            # @see Anthropic::Models::Beta::Organization::Analytics::PluginListParams
            def list(params = {})
              parsed, options =
                Anthropic::Beta::Organization::Analytics::PluginListParams.dump_request(params)
              query = Anthropic::Internal::Util.encode_query_params(parsed)
              @client.request(
                qualifiers: {beta: "true"},
                span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_ANALYTICS_PLUGINS_LIST,
                span_route: "/v1/organizations/analytics/plugins",
                span_query: %w[date ending_date filter group_by limit order order_by page starting_date],
                span_content_query: %w[filter],
                method: :get,
                path: "v1/organizations/analytics/plugins",
                query: query,
                page: Anthropic::Internal::PageCursor,
                model: Anthropic::Beta::Organization::BetaAnalyticsPluginActivity,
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
