# frozen_string_literal: true

module Anthropic
  module Models
    # Another credential of the Bundle has the same `allowed_hosts` and
    # `path_prefixes`.
    class BetaCredentialAlreadyExistsError < Anthropic::Errors::ConflictError
      # @!method error_code
      #   @return [Symbol, :credential_already_exists]

      # @return [Anthropic::Models::BetaCredentialAlreadyExistsErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::BetaCredentialAlreadyExistsErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
