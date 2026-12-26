# typed: strong

module Anthropic
  module Models
    # The request is not supported for an organization that may use customer-managed
    # encryption keys.
    class BetaCMEKNotRuledOutError < Anthropic::Errors::BadRequestError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::BetaCMEKNotRuledOutErrorDetails) }
      def details
      end
    end
  end
end
