# frozen_string_literal: true

module Anthropic
  module Models
    # The credential is read-only: it is changed in claude.ai.
    class BetaCredentialReadOnlyError < Anthropic::Errors::BadRequestError
      # @!method error_code
      #   @return [Symbol, :credential_read_only]

      # @return [Anthropic::Models::BetaCredentialReadOnlyErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::BetaCredentialReadOnlyErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
