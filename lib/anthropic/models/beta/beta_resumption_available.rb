# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaResumptionAvailable < Anthropic::Internal::Type::BaseModel
        # @!attribute token
        #   Opaque token that continues the turn. Send the request again with the response's
        #   content at the end of `messages` in an `assistant` message, and `resumption` set
        #   to `{"type": "enabled", "token": "..."}`, using this value as the token.
        #
        #   Store the token and send it back unchanged, within 24 hours. It can be far
        #   larger than the rest of the response, and its size and encoding can change.
        #
        #   @return [String]
        required :token, String

        # @!attribute type
        #
        #   @return [Symbol, :available]
        required :type, const: :available

        # @!method initialize(token:, type: :available)
        #   This stop has a token.
        #
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Beta::BetaResumptionAvailable} for more details.
        #
        #   @param token [String] Opaque token that continues the turn.
        #
        #   @param type [Symbol, :available]
      end
    end

    BetaResumptionAvailable = Beta::BetaResumptionAvailable
  end
end
