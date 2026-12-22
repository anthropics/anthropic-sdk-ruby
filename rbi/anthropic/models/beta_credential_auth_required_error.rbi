# typed: strong

module Anthropic
  module Models
    # The update lets the credential match a request that it did not match before, or
    # changes a setting in `auth`, and leaves the secret out.
    class BetaCredentialAuthRequiredError < Anthropic::Errors::BadRequestError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::BetaCredentialAuthRequiredErrorDetails) }
      def details
      end
    end
  end
end
