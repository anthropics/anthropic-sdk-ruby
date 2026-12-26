# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaResumptionTokenInvalidErrorDetails < Anthropic::Internal::Type::BaseModel
        # @!attribute error_code
        #
        #   @return [Symbol, :resumption_token_invalid]
        required :error_code, const: :resumption_token_invalid

        # @!method initialize(error_code: :resumption_token_invalid)
        #   `resumption.token` is malformed or was not issued by Anthropic. Send the token
        #   from the paused response, unchanged.
        #
        #   @param error_code [Symbol, :resumption_token_invalid]
      end
    end

    BetaResumptionTokenInvalidErrorDetails = Beta::BetaResumptionTokenInvalidErrorDetails
  end
end
