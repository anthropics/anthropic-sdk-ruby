# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaConnectorRequestApprovedErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :connector_request_approved]
          required :error_code, const: :connector_request_approved

          # @!method initialize(error_code: :connector_request_approved)
          #   The Connector Request is already approved and no member is waiting on it, so it
          #   cannot be denied. Set a Connector Request Block if members should not be able to
          #   ask for the connector again.
          #
          #   @param error_code [Symbol, :connector_request_approved]
        end
      end
    end
  end
end
