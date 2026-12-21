# typed: strong

module Anthropic
  module Models
    # The credential is read-only: it is changed in claude.ai.
    class BetaCredentialReadOnlyError < Anthropic::Errors::BadRequestError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::BetaCredentialReadOnlyErrorDetails) }
      def details
      end
    end
  end
end
