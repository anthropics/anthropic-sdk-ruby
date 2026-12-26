# frozen_string_literal: true

module Anthropic
  module Models
    class RequestJSONValuesLimitExceededErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute error_code
      #
      #   @return [Symbol, :request_json_values_limit_exceeded]
      required :error_code, const: :request_json_values_limit_exceeded

      # @!method initialize(error_code: :request_json_values_limit_exceeded)
      #   The request body holds more JSON values than the limit. Each string, number,
      #   boolean, null, array and object counts, at any depth; object keys do not. Send a
      #   request with fewer values.
      #
      #   @param error_code [Symbol, :request_json_values_limit_exceeded]
    end
  end
end
