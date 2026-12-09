# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # The list has changed since `ip_ranges_version` was read, so nothing was saved.
        # Read the list again.
        class BetaIPAllowlistVersionMismatchError < Anthropic::Errors::ConflictError
          # @!method error_code
          #   @return [Symbol, :ip_allowlist_version_mismatch]

          # @return [Anthropic::Models::Beta::Organization::BetaIPAllowlistVersionMismatchErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaIPAllowlistVersionMismatchErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
