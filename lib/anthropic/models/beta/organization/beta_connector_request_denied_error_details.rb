# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaConnectorRequestDeniedErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :connector_request_denied]
          required :error_code, const: :connector_request_denied

          # @!method initialize(error_code: :connector_request_denied)
          #   The Connector Request was denied and no member is waiting on it, so it cannot be
          #   approved. Enable the connector in claude.ai's settings, or remove any Connector
          #   Request Block and approve after a member asks again.
          #
          #   @param error_code [Symbol, :connector_request_denied]
        end
      end
    end
  end
end
