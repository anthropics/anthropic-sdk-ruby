# typed: strong

module Anthropic
  module Models
    # The request includes a host that no credential may reach.
    class BetaCredentialHostNotAllowedError < Anthropic::Errors::BadRequestError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::BetaCredentialHostNotAllowedErrorDetails) }
      def details
      end
    end
  end
end
