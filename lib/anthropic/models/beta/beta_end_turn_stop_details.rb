# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaEndTurnStopDetails < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, :end_turn]
        required :type, const: :end_turn

        # @!method initialize(type: :end_turn)
        #   The model reached a natural stopping point.
        #
        #   @param type [Symbol, :end_turn]
      end
    end

    BetaEndTurnStopDetails = Beta::BetaEndTurnStopDetails
  end
end
