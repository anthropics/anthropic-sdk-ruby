# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaPauseStopDetails < Anthropic::Internal::Type::BaseModel
        # @!attribute resumption
        #   Whether this stop has a token.
        #
        #   @return [Anthropic::Models::Beta::BetaResumptionAvailable, Anthropic::Models::Beta::BetaResumptionUnavailable]
        required :resumption, union: -> { Anthropic::Beta::BetaStopDetailsResumption }

        # @!attribute type
        #
        #   @return [Symbol, :pause_turn]
        required :type, const: :pause_turn

        # @!method initialize(resumption:, type: :pause_turn)
        #   The server paused the turn. The caller continues it by sending the request again
        #   with the response's content at the end of `messages` in an `assistant` message.
        #   That request also sends the token, or disables `resumption`.
        #
        #   @param resumption [Anthropic::Models::Beta::BetaResumptionAvailable, Anthropic::Models::Beta::BetaResumptionUnavailable] Whether this stop has a token.
        #
        #   @param type [Symbol, :pause_turn]
      end
    end

    BetaPauseStopDetails = Beta::BetaPauseStopDetails
  end
end
