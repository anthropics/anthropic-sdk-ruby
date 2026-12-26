# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaConnectorUnavailableErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :connector_unavailable]
          required :error_code, const: :connector_unavailable

          # @!method initialize(error_code: :connector_unavailable)
          #   The connector cannot be enabled for the organization, through this API or in
          #   claude.ai: for example, the connector directory no longer lists it or does not
          #   offer it to the organization. Deny the Connector Request so that the members
          #   waiting on it are answered.
          #
          #   @param error_code [Symbol, :connector_unavailable]
        end
      end
    end
  end
end
