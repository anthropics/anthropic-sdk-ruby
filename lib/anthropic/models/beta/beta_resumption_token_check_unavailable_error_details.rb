# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaResumptionTokenCheckUnavailableErrorDetails < Anthropic::Internal::Type::BaseModel
        # @!attribute error_code
        #
        #   @return [Symbol, :resumption_token_check_unavailable]
        required :error_code, const: :resumption_token_check_unavailable

        # @!method initialize(error_code: :resumption_token_check_unavailable)
        #   The server cannot check `resumption.token`, for a temporary reason. The token
        #   stays usable. Send the same request again.
        #
        #   @param error_code [Symbol, :resumption_token_check_unavailable]
      end
    end

    BetaResumptionTokenCheckUnavailableErrorDetails = Beta::BetaResumptionTokenCheckUnavailableErrorDetails
  end
end
