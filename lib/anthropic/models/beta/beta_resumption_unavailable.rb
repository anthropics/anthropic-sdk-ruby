# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaResumptionUnavailable < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, :unavailable]
        required :type, const: :unavailable

        # @!method initialize(type: :unavailable)
        #   This stop has no token.
        #
        #   @param type [Symbol, :unavailable]
      end
    end

    BetaResumptionUnavailable = Beta::BetaResumptionUnavailable
  end
end
