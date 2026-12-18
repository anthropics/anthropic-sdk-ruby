# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      module Academy
        class AcademyEnrollmentCompletedStatus < Anthropic::Internal::Type::BaseModel
          # @!attribute completed_at
          #   RFC 3339 timestamp of when the member completed the course; null when the date
          #   is not known.
          #
          #   @return [Time, nil]
          required :completed_at, Time, nil?: true

          # @!attribute type
          #
          #   @return [Symbol, :completed]
          required :type, const: :completed

          # @!method initialize(completed_at:, type: :completed)
          #   The member has completed the course.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Organization::Academy::AcademyEnrollmentCompletedStatus} for
          #   more details.
          #
          #   @param completed_at [Time, nil] RFC 3339 timestamp of when the member completed the course; null when the date…
          #
          #   @param type [Symbol, :completed]
        end
      end

      AcademyEnrollmentCompletedStatus = Academy::AcademyEnrollmentCompletedStatus
    end
  end
end
