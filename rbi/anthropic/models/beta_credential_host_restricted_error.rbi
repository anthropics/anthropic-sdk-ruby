# typed: strong

module Anthropic
  module Models
    # The organization has a network rule that blocks requests to a host in the
    # request or requires approval for them.
    class BetaCredentialHostRestrictedError < Anthropic::Errors::BadRequestError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::BetaCredentialHostRestrictedErrorDetails) }
      def details
      end
    end
  end
end
