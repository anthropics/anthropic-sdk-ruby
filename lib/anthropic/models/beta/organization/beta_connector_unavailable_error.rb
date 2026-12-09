# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # The connector cannot be enabled for the organization, through this API or in
        # claude.ai: for example, the connector directory no longer lists it or does not
        # offer it to the organization. Deny the Connector Request so that the members
        # waiting on it are answered.
        class BetaConnectorUnavailableError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :connector_unavailable]

          # @return [Anthropic::Models::Beta::Organization::BetaConnectorUnavailableErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaConnectorUnavailableErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
