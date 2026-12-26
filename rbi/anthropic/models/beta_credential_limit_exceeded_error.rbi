# typed: strong

module Anthropic
  module Models
    # The Bundle holds as many credentials as it can. Only a create returns this.
    class BetaCredentialLimitExceededError < Anthropic::Errors::BadRequestError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::BetaCredentialLimitExceededErrorDetails) }
      def details
      end
    end
  end
end
