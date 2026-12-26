# typed: strong

module Anthropic
  module Models
    module Organization
      AcademyEnrollmentInProgressStatus =
        Academy::AcademyEnrollmentInProgressStatus

      module Academy
        class AcademyEnrollmentInProgressStatus < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Organization::Academy::AcademyEnrollmentInProgressStatus,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :type

          # The member has started a lesson.
          sig { params(type: Symbol).returns(T.attached_class) }
          def self.new(type: :in_progress)
          end

          sig { override.returns({ type: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
