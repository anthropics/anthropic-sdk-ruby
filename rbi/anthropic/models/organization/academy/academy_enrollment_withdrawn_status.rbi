# typed: strong

module Anthropic
  module Models
    module Organization
      AcademyEnrollmentWithdrawnStatus =
        Academy::AcademyEnrollmentWithdrawnStatus

      module Academy
        class AcademyEnrollmentWithdrawnStatus < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Organization::Academy::AcademyEnrollmentWithdrawnStatus,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :type

          # The member has withdrawn from the course.
          sig { params(type: Symbol).returns(T.attached_class) }
          def self.new(type: :withdrawn)
          end

          sig { override.returns({ type: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
