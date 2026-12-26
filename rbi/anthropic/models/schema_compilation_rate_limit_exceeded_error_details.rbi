# typed: strong

module Anthropic
  module Models
    class SchemaCompilationRateLimitExceededErrorDetails < Anthropic::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Anthropic::SchemaCompilationRateLimitExceededErrorDetails,
            Anthropic::Internal::AnyHash
          )
        end

      sig { returns(Symbol) }
      attr_accessor :error_code

      # The request's JSON schemas can't be compiled now, usually because the
      # organization reached its schema compilation limit. Retry after the time in the
      # `retry-after` header.
      sig { params(error_code: Symbol).returns(T.attached_class) }
      def self.new(error_code: :schema_compilation_rate_limit_exceeded)
      end

      sig { override.returns({ error_code: Symbol }) }
      def to_hash
      end
    end
  end
end
