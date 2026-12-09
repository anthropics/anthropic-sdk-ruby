# typed: strong

module Anthropic
  module Models
    # The organization's IP allowlist is enforced, and the request came from an
    # address outside it or from an unknown address.
    class BetaIPNotInAllowedRangeError < Anthropic::Errors::PermissionDeniedError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::BetaIPNotInAllowedRangeErrorDetails) }
      def details
      end
    end
  end
end
