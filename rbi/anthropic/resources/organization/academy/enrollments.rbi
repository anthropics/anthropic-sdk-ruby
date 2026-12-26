# typed: strong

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
          sig do
            params(
              limit: Integer,
              order:
                Anthropic::Organization::Academy::EnrollmentListParams::Order::OrSymbol,
              order_by:
                Anthropic::Organization::Academy::EnrollmentListParams::OrderBy::OrSymbol,
              page: T.nilable(String),
              updated_at_gt: T.nilable(Time),
              updated_at_gte: T.nilable(Time),
              updated_at_lt: T.nilable(Time),
              updated_at_lte: T.nilable(Time),
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(
              Anthropic::Internal::PageCursor[
                Anthropic::Organization::Academy::AcademyEnrollment
              ]
            )
          end
          def list(
            # Number of items to return per page.
            #
            # Defaults to `20`. Ranges from `1` to `1000`.
            limit: nil,
            # Sort direction. Defaults to `desc`, newest first.
            order: nil,
            # Timestamp field to sort by. Defaults to `created_at`. Enrollments with the same
            # timestamp are sorted by `id`.
            order_by: nil,
            # Optionally set to the `next_page` token from the previous response.
            page: nil,
            # Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
            # You can combine [gte], [gt], [lte] and [lt]. [gte] and [gt] also return
            # enrollments updated slightly before the timestamp.
            updated_at_gt: nil,
            # Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
            # You can combine [gte], [gt], [lte] and [lt]. [gte] and [gt] also return
            # enrollments updated slightly before the timestamp.
            updated_at_gte: nil,
            # Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
            # You can combine [gte], [gt], [lte] and [lt]. [gte] and [gt] also return
            # enrollments updated slightly before the timestamp.
            updated_at_lt: nil,
            # Filter by `updated_at`, as an RFC 3339 timestamp. Set `order_by=updated_at` too.
            # You can combine [gte], [gt], [lte] and [lt]. [gte] and [gt] also return
            # enrollments updated slightly before the timestamp.
            updated_at_lte: nil,
            request_options: {}
          )
          end

          # @api private
          sig { params(client: Anthropic::Client).returns(T.attached_class) }
          def self.new(client:)
          end
        end
      end
    end
  end
end
