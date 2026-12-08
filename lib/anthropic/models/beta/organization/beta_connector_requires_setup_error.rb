# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # Enabling the connector needs input that only claude.ai's settings can take, so
        # it cannot be enabled through this API. An owner who enables it in claude.ai
        # approves the Connector Request.
        class BetaConnectorRequiresSetupError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :connector_requires_setup]

          # @return [Anthropic::Models::Beta::Organization::BetaConnectorRequiresSetupErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaConnectorRequiresSetupErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
