# typed: strong

module Anthropic
  module Models
    # This workspace's storage isn't ready. Try again in a minute. If it still isn't
    # ready after 10 minutes, check its status under Storage destinations in the
    # Claude Console, then contact your Anthropic account team.
    class StorageNotReadyError < Anthropic::Errors::ServiceUnavailableError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::StorageNotReadyErrorDetails) }
      def details
      end
    end
  end
end
