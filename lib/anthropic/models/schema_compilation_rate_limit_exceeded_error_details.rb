# frozen_string_literal: true

module Anthropic
  module Models
    class SchemaCompilationRateLimitExceededErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute error_code
      #
      #   @return [Symbol, :schema_compilation_rate_limit_exceeded]
      required :error_code, const: :schema_compilation_rate_limit_exceeded

      # @!method initialize(error_code: :schema_compilation_rate_limit_exceeded)
      #   The request's JSON schemas can't be compiled now, usually because the
      #   organization reached its schema compilation limit. Retry after the time in the
      #   `retry-after` header.
      #
      #   @param error_code [Symbol, :schema_compilation_rate_limit_exceeded]
    end
  end
end
