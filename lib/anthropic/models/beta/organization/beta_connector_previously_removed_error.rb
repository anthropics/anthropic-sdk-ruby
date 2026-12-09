# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # The organization enabled this connector earlier and has since removed it, and
        # only an owner in claude.ai can enable it again, which approves the Connector
        # Request.
        class BetaConnectorPreviouslyRemovedError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :connector_previously_removed]

          # @return [Anthropic::Models::Beta::Organization::BetaConnectorPreviouslyRemovedErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaConnectorPreviouslyRemovedErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
