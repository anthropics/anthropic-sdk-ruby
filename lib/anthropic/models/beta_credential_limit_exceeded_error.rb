# frozen_string_literal: true

module Anthropic
  module Models
    # The Bundle holds as many credentials as it can. Only a create returns this.
    class BetaCredentialLimitExceededError < Anthropic::Errors::BadRequestError
      # @!method error_code
      #   @return [Symbol, :credential_limit_exceeded]

      # @return [Anthropic::Models::BetaCredentialLimitExceededErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::BetaCredentialLimitExceededErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
