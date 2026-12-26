# typed: strong

module Anthropic
  module Models
    # `allowed_hosts` covers a host that a read-only credential of the Bundle also
    # covers.
    class BetaCredentialHostInUseError < Anthropic::Errors::ConflictError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::BetaCredentialHostInUseErrorDetails) }
      def details
      end
    end
  end
end
