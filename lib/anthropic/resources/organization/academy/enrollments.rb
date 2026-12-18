# frozen_string_literal: true

module Anthropic
  module Resources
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
          # {Anthropic::Models::Organization::Academy::EnrollmentListParams} for more
          # details.
          #
          # @overload list(limit: nil, order: nil, order_by: nil, page: nil, updated_at_gt: nil, updated_at_gte: nil, updated_at_lt: nil, updated_at_lte: nil, request_options: {})
          #
          # @param limit [Integer] Number of items to return per page.
          #
          # @param order [Symbol, Anthropic::Models::Organization::Academy::EnrollmentListParams::Order] Sort direction. Defaults to `desc`, newest first.
          #
          # @param order_by [Symbol, Anthropic::Models::Organization::Academy::EnrollmentListParams::OrderBy] Timestamp field to sort by. Defaults to `created_at`.
          #
          # @param page [String, nil] Optionally set to the `next_page` token from the previous response.
          #
          # @param updated_at_gt [Time, nil] Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
          #
          # @param updated_at_gte [Time, nil] Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
          #
          # @param updated_at_lt [Time, nil] Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
          #
          # @param updated_at_lte [Time, nil] Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Organization::Academy::AcademyEnrollment>]
          #
          # @see Anthropic::Models::Organization::Academy::EnrollmentListParams
          def list(params = {})
            parsed, options = Anthropic::Organization::Academy::EnrollmentListParams.dump_request(params)
            query = Anthropic::Internal::Util.encode_query_params(parsed)
            @client.request(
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
              page: Anthropic::Internal::PageCursor,
              model: Anthropic::Organization::Academy::AcademyEnrollment,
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
