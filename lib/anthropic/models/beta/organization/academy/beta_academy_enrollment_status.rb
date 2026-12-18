# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Academy
          module BetaAcademyEnrollmentStatus
            extend Anthropic::Internal::Type::Union

            discriminator :type

            # The member has enrolled.
            variant :enrolled,
                    -> { Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentEnrolledStatus }

            # The member has started a lesson.
            variant :in_progress,
                    -> { Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentInProgressStatus }

            # The member has completed the course.
            variant :completed,
                    -> { Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentCompletedStatus }

            # The member has withdrawn from the course.
            variant :withdrawn,
                    -> { Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentWithdrawnStatus }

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
            #   @return [Array(Anthropic::Models::Beta::Organization::Academy::BetaAcademyEnrollmentEnrolledStatus, Anthropic::Models::Beta::Organization::Academy::BetaAcademyEnrollmentInProgressStatus, Anthropic::Models::Beta::Organization::Academy::BetaAcademyEnrollmentCompletedStatus, Anthropic::Models::Beta::Organization::Academy::BetaAcademyEnrollmentWithdrawnStatus)]

            # Creates a new instance of the variant class whose `type` matches the given
            # value, passing the remaining arguments to its constructor.
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Organization::Academy::BetaAcademyEnrollmentStatus}
            # for more details.
            #
            # @param type [Symbol, Anthropic::Models::Beta::Organization::Academy::BetaAcademyEnrollmentStatus::Type, String]
            #
            # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
            #
            #   @option args [Time, nil] :completed_at RFC 3339 timestamp of when the member completed the course; null when the date…
            #
            # @raise [ArgumentError]
            # @return [Anthropic::Models::Beta::Organization::Academy::BetaAcademyEnrollmentEnrolledStatus, Anthropic::Models::Beta::Organization::Academy::BetaAcademyEnrollmentInProgressStatus, Anthropic::Models::Beta::Organization::Academy::BetaAcademyEnrollmentCompletedStatus, Anthropic::Models::Beta::Organization::Academy::BetaAcademyEnrollmentWithdrawnStatus]
            def self.new(type:, **args)
              case type.to_sym
              when :enrolled
                Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentEnrolledStatus.new(**args)
              when :in_progress
                Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentInProgressStatus.new(**args)
              when :completed
                Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentCompletedStatus.new(**args)
              when :withdrawn
                Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentWithdrawnStatus.new(**args)
              else
                raise ArgumentError, "unknown type: #{type}"
              end
            end
          end
        end
      end
    end
  end
end
