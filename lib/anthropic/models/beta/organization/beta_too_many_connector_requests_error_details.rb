# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaTooManyConnectorRequestsErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :too_many_connector_requests]
          required :error_code, const: :too_many_connector_requests

          # @!method initialize(error_code: :too_many_connector_requests)
          #   There are more connector requests than this endpoint can read in one call, and
          #   retrying will not help. The message says which filter, if any, narrows the call.
          #
          #   @param error_code [Symbol, :too_many_connector_requests]
        end
      end
    end
  end
end
