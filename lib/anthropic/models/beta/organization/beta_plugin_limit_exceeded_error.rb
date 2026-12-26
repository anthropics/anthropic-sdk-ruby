# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # The update adds an entry, and the list would hold more distinct entries than the
        # limit.
        class BetaPluginLimitExceededError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :plugin_limit_exceeded]

          # @return [Anthropic::Models::Beta::Organization::BetaPluginLimitExceededErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaPluginLimitExceededErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
