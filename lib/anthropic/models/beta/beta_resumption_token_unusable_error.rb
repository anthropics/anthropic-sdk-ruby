# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      # The request could not continue from `resumption.token`. To start a new turn,
      # remove the token and the blocks you appended, or on a Thread, create a new
      # Thread.
      class BetaResumptionTokenUnusableError < Anthropic::Errors::BadRequestError
        # @!method error_code
        #   @return [Symbol, :resumption_token_unusable]

        # @return [Anthropic::Models::Beta::BetaResumptionTokenUnusableErrorDetails]
        def details
          Anthropic::Internal::Type::Converter.coerce(
            Anthropic::Beta::BetaResumptionTokenUnusableErrorDetails,
            Anthropic::Internal::Util.dig(body, [:error, :details])
          )
        end
      end
    end
  end
end
