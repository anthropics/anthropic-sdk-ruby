# frozen_string_literal: true

module Anthropic
  module Models
    # `allowed_hosts` covers a host that a read-only credential of the Bundle also
    # covers.
    class BetaCredentialHostInUseError < Anthropic::Errors::ConflictError
      # @!method error_code
      #   @return [Symbol, :credential_host_in_use]

      # @return [Anthropic::Models::BetaCredentialHostInUseErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::BetaCredentialHostInUseErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
