# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      # `resumption.token` is malformed or was not issued by Anthropic. Send the token
      # from the paused response, unchanged.
      class BetaResumptionTokenInvalidError < Anthropic::Errors::BadRequestError
        # @!method error_code
        #   @return [Symbol, :resumption_token_invalid]

        # @return [Anthropic::Models::Beta::BetaResumptionTokenInvalidErrorDetails]
        def details
          Anthropic::Internal::Type::Converter.coerce(
            Anthropic::Beta::BetaResumptionTokenInvalidErrorDetails,
            Anthropic::Internal::Util.dig(body, [:error, :details])
          )
        end
      end
    end
  end
end
