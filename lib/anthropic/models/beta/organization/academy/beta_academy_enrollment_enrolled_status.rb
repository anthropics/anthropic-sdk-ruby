# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Academy
          class BetaAcademyEnrollmentEnrolledStatus < Anthropic::Internal::Type::BaseModel
            # @!attribute type
            #
            #   @return [Symbol, :enrolled]
            required :type, const: :enrolled

            # @!method initialize(type: :enrolled)
            #   The member has enrolled.
            #
            #   @param type [Symbol, :enrolled]
          end
        end
      end
    end
  end
end
