# frozen_string_literal: true

module Anthropic
  module Models
    # The organization has a network rule that blocks requests to a host in the
    # request or requires approval for them.
    class BetaCredentialHostRestrictedError < Anthropic::Errors::BadRequestError
      # @!method error_code
      #   @return [Symbol, :credential_host_restricted]

      # @return [Anthropic::Models::BetaCredentialHostRestrictedErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::BetaCredentialHostRestrictedErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
