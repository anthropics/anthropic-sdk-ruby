# typed: strong

module Anthropic
  module Models
    # Another credential of the Bundle has the same `allowed_hosts` and
    # `path_prefixes`.
    class BetaCredentialAlreadyExistsError < Anthropic::Errors::ConflictError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::BetaCredentialAlreadyExistsErrorDetails) }
      def details
      end
    end
  end
end
