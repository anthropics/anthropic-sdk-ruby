# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      # With `resumption` enabled, only a token can continue this response. Send the
      # token from the paused response. If it has no token, start a new turn or disable
      # `resumption`.
      class BetaResumptionTokenRequiredError < Anthropic::Errors::BadRequestError
        # @!method error_code
        #   @return [Symbol, :resumption_token_required]

        # @return [Anthropic::Models::Beta::BetaResumptionTokenRequiredErrorDetails]
        def details
          Anthropic::Internal::Type::Converter.coerce(
            Anthropic::Beta::BetaResumptionTokenRequiredErrorDetails,
            Anthropic::Internal::Util.dig(body, [:error, :details])
          )
        end
      end
    end
  end
end
