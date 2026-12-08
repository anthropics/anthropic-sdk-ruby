# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # The Connector Request is already approved and no member is waiting on it, so it
        # cannot be denied. Set a Connector Request Block if members should not be able to
        # ask for the connector again.
        class BetaConnectorRequestApprovedError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :connector_request_approved]

          # @return [Anthropic::Models::Beta::Organization::BetaConnectorRequestApprovedErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaConnectorRequestApprovedErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
