# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Academy
          module BetaAcademyEnrollmentStatus
            extend Anthropic::Internal::Type::Union

            Variants =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentEnrolledStatus,
                  Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentInProgressStatus,
                  Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentCompletedStatus,
                  Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentWithdrawnStatus
                )
              end

            module Type
              extend Anthropic::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentStatus::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              ENROLLED =
                T.let(
                  :enrolled,
                  Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentStatus::Type::TaggedSymbol
                )
              IN_PROGRESS =
                T.let(
                  :in_progress,
                  Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentStatus::Type::TaggedSymbol
                )
              COMPLETED =
                T.let(
                  :completed,
                  Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentStatus::Type::TaggedSymbol
                )
              WITHDRAWN =
                T.let(
                  :withdrawn,
                  Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentStatus::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentStatus::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentStatus::Variants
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
                  Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentStatus::Type::OrSymbol,
                completed_at: T.nilable(Time)
              ).returns(
                Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentStatus::Variants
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
end
