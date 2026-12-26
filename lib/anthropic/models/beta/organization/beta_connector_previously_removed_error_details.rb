# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaConnectorPreviouslyRemovedErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :connector_previously_removed]
          required :error_code, const: :connector_previously_removed

          # @!method initialize(error_code: :connector_previously_removed)
          #   The organization enabled this connector earlier and has since removed it, and
          #   only an owner in claude.ai can enable it again, which approves the Connector
          #   Request.
          #
          #   @param error_code [Symbol, :connector_previously_removed]
        end
      end
    end
  end
end
