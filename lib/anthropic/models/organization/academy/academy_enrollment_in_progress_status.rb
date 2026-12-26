# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      module Academy
        class AcademyEnrollmentInProgressStatus < Anthropic::Internal::Type::BaseModel
          # @!attribute type
          #
          #   @return [Symbol, :in_progress]
          required :type, const: :in_progress

          # @!method initialize(type: :in_progress)
          #   The member has started a lesson.
          #
          #   @param type [Symbol, :in_progress]
        end
      end

      AcademyEnrollmentInProgressStatus = Academy::AcademyEnrollmentInProgressStatus
    end
  end
end
