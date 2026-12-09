# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Compliance
        module Review
          class BetaComplianceReviewRefusalAction < Anthropic::Internal::Type::BaseModel
            # @!attribute type
            #
            #   @return [Symbol, :refusal]
            required :type, const: :refusal

            # @!method initialize(type: :refusal)
            #   At least one listed message ended in a refusal.
            #
            #   @param type [Symbol, :refusal]
          end
        end
      end
    end
  end
end
