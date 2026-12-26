# typed: strong

module Anthropic
  module Models
    # The request body holds more JSON values than the limit. Each string, number,
    # boolean, null, array and object counts, at any depth; object keys do not. Send a
    # request with fewer values.
    class RequestJSONValuesLimitExceededError < Anthropic::Errors::BadRequestError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::RequestJSONValuesLimitExceededErrorDetails) }
      def details
      end
    end
  end
end
