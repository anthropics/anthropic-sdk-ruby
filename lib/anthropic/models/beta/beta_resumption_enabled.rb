# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaResumptionEnabled < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, :enabled]
        required :type, const: :enabled

        # @!attribute token
        #   The token in `stop_details.resumption` of the response that this request
        #   continues.
        #
        #   @return [String, nil]
        optional :token, String, nil?: true

        # @!method initialize(token: nil, type: :enabled)
        #   Pause the turn at a limit.
        #
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Beta::BetaResumptionEnabled} for more details.
        #
        #   @param token [String, nil] The token in `stop_details.resumption` of the response that this request…
        #
        #   @param type [Symbol, :enabled]
      end
    end

    BetaResumptionEnabled = Beta::BetaResumptionEnabled
  end
end
