# typed: strong

module Anthropic
  module Models
    # This workspace isn't ready yet: it's still being connected to its storage. Try
    # again in a minute.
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
