# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      module Academy
        module AcademyEnrollmentStatus
          extend Anthropic::Internal::Type::Union

          discriminator :type

          # The member has enrolled.
          variant :enrolled, -> { Anthropic::Organization::Academy::AcademyEnrollmentEnrolledStatus }

          # The member has started a lesson.
          variant :in_progress, -> { Anthropic::Organization::Academy::AcademyEnrollmentInProgressStatus }

          # The member has completed the course.
          variant :completed, -> { Anthropic::Organization::Academy::AcademyEnrollmentCompletedStatus }

          # The member has withdrawn from the course.
          variant :withdrawn, -> { Anthropic::Organization::Academy::AcademyEnrollmentWithdrawnStatus }

          module Type
            extend Anthropic::Internal::Type::Enum

            ENROLLED = :enrolled
            IN_PROGRESS = :in_progress
            COMPLETED = :completed
            WITHDRAWN = :withdrawn

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @!method self.variants
          #   @return [Array(Anthropic::Models::Organization::Academy::AcademyEnrollmentEnrolledStatus, Anthropic::Models::Organization::Academy::AcademyEnrollmentInProgressStatus, Anthropic::Models::Organization::Academy::AcademyEnrollmentCompletedStatus, Anthropic::Models::Organization::Academy::AcademyEnrollmentWithdrawnStatus)]

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Organization::Academy::AcademyEnrollmentStatus} for more
          # details.
          #
          # @param type [Symbol, Anthropic::Models::Organization::Academy::AcademyEnrollmentStatus::Type, String]
          #
          # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
          #
          #   @option args [Time, nil] :completed_at RFC 3339 timestamp of when the member completed the course; null when the date…
          #
          # @raise [ArgumentError]
          # @return [Anthropic::Models::Organization::Academy::AcademyEnrollmentEnrolledStatus, Anthropic::Models::Organization::Academy::AcademyEnrollmentInProgressStatus, Anthropic::Models::Organization::Academy::AcademyEnrollmentCompletedStatus, Anthropic::Models::Organization::Academy::AcademyEnrollmentWithdrawnStatus]
          def self.new(type:, **args)
            case type.to_sym
            when :enrolled
              Anthropic::Organization::Academy::AcademyEnrollmentEnrolledStatus.new(**args)
            when :in_progress
              Anthropic::Organization::Academy::AcademyEnrollmentInProgressStatus.new(**args)
            when :completed
              Anthropic::Organization::Academy::AcademyEnrollmentCompletedStatus.new(**args)
            when :withdrawn
              Anthropic::Organization::Academy::AcademyEnrollmentWithdrawnStatus.new(**args)
            else
              raise ArgumentError, "unknown type: #{type}"
            end
          end
        end
      end

      AcademyEnrollmentStatus = Academy::AcademyEnrollmentStatus
    end
  end
end
