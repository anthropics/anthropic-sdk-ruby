# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # The update adds a Plugin that is not available to the organization.
        class BetaPluginNotAvailableError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :plugin_not_available]

          # @return [Anthropic::Models::Beta::Organization::BetaPluginNotAvailableErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaPluginNotAvailableErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
