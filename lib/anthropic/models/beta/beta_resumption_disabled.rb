# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaResumptionDisabled < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, :disabled]
        required :type, const: :disabled

        # @!method initialize(type: :disabled)
        #   End the response at a limit.
        #
        #   @param type [Symbol, :disabled]
      end
    end

    BetaResumptionDisabled = Beta::BetaResumptionDisabled
  end
end
