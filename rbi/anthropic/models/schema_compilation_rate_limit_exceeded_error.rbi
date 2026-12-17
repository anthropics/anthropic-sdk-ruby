# typed: strong

module Anthropic
  module Models
    # The request's JSON schemas can't be compiled now, usually because the
    # organization reached its schema compilation limit. Retry after the time in the
    # `retry-after` header.
    class SchemaCompilationRateLimitExceededError < Anthropic::Errors::RateLimitError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::SchemaCompilationRateLimitExceededErrorDetails) }
      def details
      end
    end
  end
end
