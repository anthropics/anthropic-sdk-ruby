# frozen_string_literal: true

module Anthropic
  module Models
    # The request's JSON schemas can't be compiled now, usually because the
    # organization reached its schema compilation limit. Retry after the time in the
    # `retry-after` header.
    class SchemaCompilationRateLimitExceededError < Anthropic::Errors::RateLimitError
      # @!method error_code
      #   @return [Symbol, :schema_compilation_rate_limit_exceeded]

      # @return [Anthropic::Models::SchemaCompilationRateLimitExceededErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::SchemaCompilationRateLimitExceededErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
