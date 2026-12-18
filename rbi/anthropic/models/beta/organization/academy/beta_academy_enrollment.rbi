# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Academy
          class BetaAcademyEnrollment < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::Academy::BetaAcademyEnrollment,
                  Anthropic::Internal::AnyHash
                )
              end

            # Tagged ID of the enrollment (`acen_` prefix).
            sig { returns(String) }
            attr_accessor :id

            # The member whose enrollment this is. Check `type` before reading the other
            # fields, because other types can be added.
            sig do
              returns(
                Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentUserActor
              )
            end
            attr_reader :actor

            sig do
              params(
                actor:
                  Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentUserActor::OrHash
              ).void
            end
            attr_writer :actor

            # RFC 3339 timestamp of when the member's badge for the course was issued; null
            # while the member has no badge.
            sig { returns(T.nilable(Time)) }
            attr_accessor :badge_issued_at

            # ID of the course (`acco_` prefix).
            sig { returns(String) }
            attr_accessor :course_id

            # The course's current title, in English; null when the course is no longer
            # offered to the organization.
            sig { returns(T.nilable(String)) }
            attr_accessor :course_title

            # RFC 3339 timestamp of when the member first enrolled.
            sig { returns(Time) }
            attr_accessor :created_at

            # How far the member got. Treat a `type` that you do not recognize as not
            # completed.
            sig do
              returns(
                Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentStatus::Variants
              )
            end
            attr_accessor :status

            sig { returns(Symbol) }
            attr_accessor :type

            # RFC 3339 timestamp of the latest of: when Claude Academy recorded the
            # enrollment, the last change to `status` or `badge_issued_at`, and when the
            # member moved the enrollment to this organization.
            sig { returns(Time) }
            attr_accessor :updated_at

            # One member's record in one Claude Academy course.
            sig do
              params(
                id: String,
                actor:
                  Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentUserActor::OrHash,
                badge_issued_at: T.nilable(Time),
                course_id: String,
                course_title: T.nilable(String),
                created_at: Time,
                status:
                  T.any(
                    Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentEnrolledStatus::OrHash,
                    Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentInProgressStatus::OrHash,
                    Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentCompletedStatus::OrHash,
                    Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentWithdrawnStatus::OrHash
                  ),
                updated_at: Time,
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Tagged ID of the enrollment (`acen_` prefix).
              id:,
              # The member whose enrollment this is. Check `type` before reading the other
              # fields, because other types can be added.
              actor:,
              # RFC 3339 timestamp of when the member's badge for the course was issued; null
              # while the member has no badge.
              badge_issued_at:,
              # ID of the course (`acco_` prefix).
              course_id:,
              # The course's current title, in English; null when the course is no longer
              # offered to the organization.
              course_title:,
              # RFC 3339 timestamp of when the member first enrolled.
              created_at:,
              # How far the member got. Treat a `type` that you do not recognize as not
              # completed.
              status:,
              # RFC 3339 timestamp of the latest of: when Claude Academy recorded the
              # enrollment, the last change to `status` or `badge_issued_at`, and when the
              # member moved the enrollment to this organization.
              updated_at:,
              type: :academy_enrollment
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  actor:
                    Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentUserActor,
                  badge_issued_at: T.nilable(Time),
                  course_id: String,
                  course_title: T.nilable(String),
                  created_at: Time,
                  status:
                    Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentStatus::Variants,
                  type: Symbol,
                  updated_at: Time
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
end
