# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Organization
        class Academy
          class Enrollments
            # List the Academy Enrollments of the organization's members. Each one shows a
            # member's progress in one Claude Academy course.
            #
            # The list includes only current members' enrollments that count toward the
            # organization. An enrollment usually counts toward the organization that the
            # member was signed in to when they enrolled. An enrollment can leave the list
            # without notice, such as when a member leaves the organization or deletes their
            # Claude Academy data.
            #
            # **Accepted credentials:** an Admin API key with the `read:academy` scope.
            #
            # This endpoint is available to Claude Enterprise organizations only. It is not
            # available to Claude Platform (Claude Console) organizations, or to organizations
            # with HIPAA readiness enabled.
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Organization::Academy::EnrollmentListParams} for more
            # details.
            #
            # @overload list(limit: nil, order: nil, order_by: nil, page: nil, updated_at_gt: nil, updated_at_gte: nil, updated_at_lt: nil, updated_at_lte: nil, betas: nil, request_options: {})
            #
            # @param limit [Integer] Query param: Number of items to return per page.
            #
            # @param order [Symbol, Anthropic::Models::Beta::Organization::Academy::EnrollmentListParams::Order] Query param: Sort direction. Defaults to `desc`, newest first.
            #
            # @param order_by [Symbol, Anthropic::Models::Beta::Organization::Academy::EnrollmentListParams::OrderBy] Query param: Timestamp field to sort by. Defaults to `created_at`.
            #
            # @param page [String, nil] Query param: Optionally set to the `next_page` token from the previous response.
            #
            # @param updated_at_gt [Time, nil] Query param: Filter by `updated_at`, as an RFC 3339 timestamp.
            #
            # @param updated_at_gte [Time, nil] Query param: Filter by `updated_at`, as an RFC 3339 timestamp.
            #
            # @param updated_at_lt [Time, nil] Query param: Filter by `updated_at`, as an RFC 3339 timestamp.
            #
            # @param updated_at_lte [Time, nil] Query param: Filter by `updated_at`, as an RFC 3339 timestamp.
            #
            # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: Optional header to specify the beta version(s) you want to use.
            #
            # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Beta::Organization::Academy::BetaAcademyEnrollment>]
            #
            # @see Anthropic::Models::Beta::Organization::Academy::EnrollmentListParams
            def list(params = {})
              query_params =
                [
                  :limit,
                  :order,
                  :order_by,
                  :page,
                  :updated_at_gt,
                  :updated_at_gte,
                  :updated_at_lt,
                  :updated_at_lte
                ]
              parsed, options =
                Anthropic::Beta::Organization::Academy::EnrollmentListParams.dump_request(params)
              query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
              @client.request(
                qualifiers: {beta: "true"},
                span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_ACADEMY_ENROLLMENTS_LIST,
                span_route: "/v1/organizations/academy/enrollments",
                span_query: %w[
                  limit
                  order
                  order_by
                  page
                  updated_at[gt]
                  updated_at[gte]
                  updated_at[lt]
                  updated_at[lte]
                ],
                method: :get,
                path: "v1/organizations/academy/enrollments",
                query: query.transform_keys(
                  updated_at_gt: "updated_at[gt]",
                  updated_at_gte: "updated_at[gte]",
                  updated_at_lt: "updated_at[lt]",
                  updated_at_lte: "updated_at[lte]"
                ),
                headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
                page: Anthropic::Internal::PageCursor,
                model: Anthropic::Beta::Organization::Academy::BetaAcademyEnrollment,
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
