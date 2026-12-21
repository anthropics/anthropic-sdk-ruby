# typed: strong

module Anthropic
  module Models
    module Organization
      AcademyEnrollmentStatus = Academy::AcademyEnrollmentStatus

      module Academy
        module AcademyEnrollmentStatus
          extend Anthropic::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Anthropic::Organization::Academy::AcademyEnrollmentEnrolledStatus,
                Anthropic::Organization::Academy::AcademyEnrollmentInProgressStatus,
                Anthropic::Organization::Academy::AcademyEnrollmentCompletedStatus,
                Anthropic::Organization::Academy::AcademyEnrollmentWithdrawnStatus
              )
            end

          module Type
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Organization::Academy::AcademyEnrollmentStatus::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ENROLLED =
              T.let(
                :enrolled,
                Anthropic::Organization::Academy::AcademyEnrollmentStatus::Type::TaggedSymbol
              )
            IN_PROGRESS =
              T.let(
                :in_progress,
                Anthropic::Organization::Academy::AcademyEnrollmentStatus::Type::TaggedSymbol
              )
            COMPLETED =
              T.let(
                :completed,
                Anthropic::Organization::Academy::AcademyEnrollmentStatus::Type::TaggedSymbol
              )
            WITHDRAWN =
              T.let(
                :withdrawn,
                Anthropic::Organization::Academy::AcademyEnrollmentStatus::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Organization::Academy::AcademyEnrollmentStatus::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          sig do
            override.returns(
              T::Array[
                Anthropic::Organization::Academy::AcademyEnrollmentStatus::Variants
              ]
            )
          end
          def self.variants
          end

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          sig do
            params(
              type:
                Anthropic::Organization::Academy::AcademyEnrollmentStatus::Type::OrSymbol,
              completed_at: T.nilable(Time)
            ).returns(
              Anthropic::Organization::Academy::AcademyEnrollmentStatus::Variants
            )
          end
          def self.new(
            type:,
            # RFC 3339 timestamp of when the member completed the course; null when the date
            # is not known.
            completed_at: nil
          )
          end
        end
      end
    end
  end
end
