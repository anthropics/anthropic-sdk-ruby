# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      # The server cannot check `resumption.token`, for a temporary reason. The token
      # stays usable. Send the same request again.
      class BetaResumptionTokenCheckUnavailableError < Anthropic::Errors::OverloadedError
        # @!method error_code
        #   @return [Symbol, :resumption_token_check_unavailable]

        # @return [Anthropic::Models::Beta::BetaResumptionTokenCheckUnavailableErrorDetails]
        def details
          Anthropic::Internal::Type::Converter.coerce(
            Anthropic::Beta::BetaResumptionTokenCheckUnavailableErrorDetails,
            Anthropic::Internal::Util.dig(body, [:error, :details])
          )
        end
      end
    end
  end
end
