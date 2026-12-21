# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaMaxTokensStopDetails < Anthropic::Internal::Type::BaseModel
        # @!attribute resumption
        #   Whether this stop has a token.
        #
        #   @return [Anthropic::Models::Beta::BetaResumptionAvailable, Anthropic::Models::Beta::BetaResumptionUnavailable]
        required :resumption, union: -> { Anthropic::Beta::BetaStopDetailsResumption }

        # @!attribute type
        #
        #   @return [Symbol, :max_tokens]
        required :type, const: :max_tokens

        # @!method initialize(resumption:, type: :max_tokens)
        #   The response reached `max_tokens`.
        #
        #   @param resumption [Anthropic::Models::Beta::BetaResumptionAvailable, Anthropic::Models::Beta::BetaResumptionUnavailable] Whether this stop has a token.
        #
        #   @param type [Symbol, :max_tokens]
      end
    end

    BetaMaxTokensStopDetails = Beta::BetaMaxTokensStopDetails
  end
end
