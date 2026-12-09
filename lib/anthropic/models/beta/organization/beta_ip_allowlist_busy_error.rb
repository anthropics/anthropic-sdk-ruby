# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # Other changes to the organization were in progress, so nothing was saved. Repeat
        # the request.
        class BetaIPAllowlistBusyError < Anthropic::Errors::ConflictError
          # @!method error_code
          #   @return [Symbol, :ip_allowlist_busy]

          # @return [Anthropic::Models::Beta::Organization::BetaIPAllowlistBusyErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaIPAllowlistBusyErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
