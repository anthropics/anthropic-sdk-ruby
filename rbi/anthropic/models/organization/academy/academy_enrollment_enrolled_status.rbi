# typed: strong

module Anthropic
  module Models
    module Organization
      AcademyEnrollmentEnrolledStatus = Academy::AcademyEnrollmentEnrolledStatus

      module Academy
        class AcademyEnrollmentEnrolledStatus < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Organization::Academy::AcademyEnrollmentEnrolledStatus,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :type

          # The member has enrolled.
          sig { params(type: Symbol).returns(T.attached_class) }
          def self.new(type: :enrolled)
          end

          sig { override.returns({ type: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
