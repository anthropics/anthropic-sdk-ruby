# typed: strong

module Anthropic
  module Models
    class RequestJSONValuesLimitExceededErrorDetails < Anthropic::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Anthropic::RequestJSONValuesLimitExceededErrorDetails,
            Anthropic::Internal::AnyHash
          )
        end

      sig { returns(Symbol) }
      attr_accessor :error_code

      # The request body holds more JSON values than the limit. Each string, number,
      # boolean, null, array and object counts, at any depth; object keys do not. Send a
      # request with fewer values.
      sig { params(error_code: Symbol).returns(T.attached_class) }
      def self.new(error_code: :request_json_values_limit_exceeded)
      end

      sig { override.returns({ error_code: Symbol }) }
      def to_hash
      end
    end
  end
end
