# typed: strong

module Anthropic
  module Models
    # Remote sessions are not enabled for the organization.
    class BetaRemoteSessionsNotEnabledError < Anthropic::Errors::PermissionDeniedError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::BetaRemoteSessionsNotEnabledErrorDetails) }
      def details
      end
    end
  end
end
