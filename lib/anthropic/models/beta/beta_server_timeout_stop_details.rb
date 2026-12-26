# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaServerTimeoutStopDetails < Anthropic::Internal::Type::BaseModel
        # @!attribute resumption
        #   Whether this stop has a token.
        #
        #   @return [Anthropic::Models::Beta::BetaResumptionAvailable, Anthropic::Models::Beta::BetaResumptionUnavailable]
        required :resumption, union: -> { Anthropic::Beta::BetaStopDetailsResumption }

        # @!attribute type
        #
        #   @return [Symbol, :server_timeout]
        required :type, const: :server_timeout

        # @!method initialize(resumption:, type: :server_timeout)
        #   The response reached the server timeout.
        #
        #   @param resumption [Anthropic::Models::Beta::BetaResumptionAvailable, Anthropic::Models::Beta::BetaResumptionUnavailable] Whether this stop has a token.
        #
        #   @param type [Symbol, :server_timeout]
      end
    end

    BetaServerTimeoutStopDetails = Beta::BetaServerTimeoutStopDetails
  end
end
