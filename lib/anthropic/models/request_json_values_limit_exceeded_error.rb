# frozen_string_literal: true

module Anthropic
  module Models
    # The request body holds more JSON values than the limit. Each string, number,
    # boolean, null, array and object counts, at any depth; object keys do not. Send a
    # request with fewer values.
    class RequestJSONValuesLimitExceededError < Anthropic::Errors::BadRequestError
      # @!method error_code
      #   @return [Symbol, :request_json_values_limit_exceeded]

      # @return [Anthropic::Models::RequestJSONValuesLimitExceededErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::RequestJSONValuesLimitExceededErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
