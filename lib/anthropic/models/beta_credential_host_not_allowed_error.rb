# frozen_string_literal: true

module Anthropic
  module Models
    # The request includes a host that no credential may reach.
    class BetaCredentialHostNotAllowedError < Anthropic::Errors::BadRequestError
      # @!method error_code
      #   @return [Symbol, :credential_host_not_allowed]

      # @return [Anthropic::Models::BetaCredentialHostNotAllowedErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::BetaCredentialHostNotAllowedErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
