# frozen_string_literal: true

module Anthropic
  module Models
    # The update lets the credential match a request that it did not match before, or
    # changes a setting in `auth`, and leaves the secret out.
    class BetaCredentialAuthRequiredError < Anthropic::Errors::BadRequestError
      # @!method error_code
      #   @return [Symbol, :credential_auth_required]

      # @return [Anthropic::Models::BetaCredentialAuthRequiredErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::BetaCredentialAuthRequiredErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
