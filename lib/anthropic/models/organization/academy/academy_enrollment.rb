# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      module Academy
        # @see Anthropic::Resources::Organization::Academy::Enrollments#list
        class AcademyEnrollment < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   Tagged ID of the enrollment (`acen_` prefix).
          #
          #   @return [String]
          required :id, String

          # @!attribute actor
          #   The member whose enrollment this is. Check `type` before reading the other
          #   fields, because other types can be added.
          #
          #   @return [Anthropic::Models::Organization::Academy::AcademyEnrollmentUserActor]
          required :actor, -> { Anthropic::Organization::Academy::AcademyEnrollmentUserActor }

          # @!attribute badge_issued_at
          #   RFC 3339 timestamp of when the member's badge for the course was issued; null
          #   while the member has no badge.
          #
          #   @return [Time, nil]
          required :badge_issued_at, Time, nil?: true

          # @!attribute course_id
          #   ID of the course (`acco_` prefix).
          #
          #   @return [String]
          required :course_id, String

          # @!attribute course_title
          #   The course's current title, in English; null when the course is no longer
          #   offered to the organization.
          #
          #   @return [String, nil]
          required :course_title, String, nil?: true

          # @!attribute created_at
          #   RFC 3339 timestamp of when the member first enrolled.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute status
          #   How far the member got. Treat a `type` that you do not recognize as not
          #   completed.
          #
          #   @return [Anthropic::Models::Organization::Academy::AcademyEnrollmentEnrolledStatus, Anthropic::Models::Organization::Academy::AcademyEnrollmentInProgressStatus, Anthropic::Models::Organization::Academy::AcademyEnrollmentCompletedStatus, Anthropic::Models::Organization::Academy::AcademyEnrollmentWithdrawnStatus]
          required :status, union: -> { Anthropic::Organization::Academy::AcademyEnrollmentStatus }

          # @!attribute type
          #
          #   @return [Symbol, :academy_enrollment]
          required :type, const: :academy_enrollment

          # @!attribute updated_at
          #   RFC 3339 timestamp of the latest of: when Claude Academy recorded the
          #   enrollment, the last change to `status` or `badge_issued_at`, and when the
          #   member moved the enrollment to this organization.
          #
          #   @return [Time]
          required :updated_at, Time

          # @!method initialize(id:, actor:, badge_issued_at:, course_id:, course_title:, created_at:, status:, updated_at:, type: :academy_enrollment)
          #   One member's record in one Claude Academy course.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Organization::Academy::AcademyEnrollment} for more details.
          #
          #   @param id [String] Tagged ID of the enrollment (`acen_` prefix).
          #
          #   @param actor [Anthropic::Models::Organization::Academy::AcademyEnrollmentUserActor] The member whose enrollment this is.
          #
          #   @param badge_issued_at [Time, nil] RFC 3339 timestamp of when the member's badge for the course was issued; null…
          #
          #   @param course_id [String] ID of the course (`acco_` prefix).
          #
          #   @param course_title [String, nil] The course's current title, in English; null when the course is no longer…
          #
          #   @param created_at [Time] RFC 3339 timestamp of when the member first enrolled.
          #
          #   @param status [Anthropic::Models::Organization::Academy::AcademyEnrollmentEnrolledStatus, Anthropic::Models::Organization::Academy::AcademyEnrollmentInProgressStatus, Anthropic::Models::Organization::Academy::AcademyEnrollmentCompletedStatus, Anthropic::Models::Organization::Academy::AcademyEnrollmentWithdrawnStatus] How far the member got.
          #
          #   @param updated_at [Time] RFC 3339 timestamp of the latest of: when Claude Academy recorded the…
          #
          #   @param type [Symbol, :academy_enrollment]
        end
      end

      AcademyEnrollment = Academy::AcademyEnrollment
    end
  end
end
