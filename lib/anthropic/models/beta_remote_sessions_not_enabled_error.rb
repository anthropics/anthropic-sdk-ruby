# frozen_string_literal: true

module Anthropic
  module Models
    # Remote sessions are not enabled for the organization.
    class BetaRemoteSessionsNotEnabledError < Anthropic::Errors::PermissionDeniedError
      # @!method error_code
      #   @return [Symbol, :remote_sessions_not_enabled]

      # @return [Anthropic::Models::BetaRemoteSessionsNotEnabledErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::BetaRemoteSessionsNotEnabledErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
