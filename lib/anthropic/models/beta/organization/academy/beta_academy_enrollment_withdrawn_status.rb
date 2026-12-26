# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Academy
          class BetaAcademyEnrollmentWithdrawnStatus < Anthropic::Internal::Type::BaseModel
            # @!attribute type
            #
            #   @return [Symbol, :withdrawn]
            required :type, const: :withdrawn

            # @!method initialize(type: :withdrawn)
            #   The member has withdrawn from the course.
            #
            #   @param type [Symbol, :withdrawn]
          end
        end
      end
    end
  end
end
