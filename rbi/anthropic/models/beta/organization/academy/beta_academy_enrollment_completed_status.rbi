# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Academy
          class BetaAcademyEnrollmentCompletedStatus < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentCompletedStatus,
                  Anthropic::Internal::AnyHash
                )
              end

            # RFC 3339 timestamp of when the member completed the course; null when the date
            # is not known.
            sig { returns(T.nilable(Time)) }
            attr_accessor :completed_at

            sig { returns(Symbol) }
            attr_accessor :type

            # The member has completed the course.
            sig do
              params(completed_at: T.nilable(Time), type: Symbol).returns(
                T.attached_class
              )
            end
            def self.new(
              # RFC 3339 timestamp of when the member completed the course; null when the date
              # is not known.
              completed_at:,
              type: :completed
            )
            end

            sig do
              override.returns({ completed_at: T.nilable(Time), type: Symbol })
            end
            def to_hash
            end
          end
        end
      end
    end
  end
end
