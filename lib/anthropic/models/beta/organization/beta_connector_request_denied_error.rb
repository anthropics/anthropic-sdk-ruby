# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # The Connector Request was denied and no member is waiting on it, so it cannot be
        # approved. Enable the connector in claude.ai's settings, or remove any Connector
        # Request Block and approve after a member asks again.
        class BetaConnectorRequestDeniedError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :connector_request_denied]

          # @return [Anthropic::Models::Beta::Organization::BetaConnectorRequestDeniedErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaConnectorRequestDeniedErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
