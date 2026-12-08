# typed: strong

module Anthropic
  module Models
    # The request is not supported for an organization that uses customer-managed
    # encryption keys.
    class BetaCMEKOperationUnsupportedError < Anthropic::Errors::BadRequestError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::BetaCMEKOperationUnsupportedErrorDetails) }
      def details
      end
    end
  end
end
