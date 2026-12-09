# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # Anthropic sets this organization's IP allowlist, so only Anthropic support can
        # change it.
        class BetaIPAllowlistChangesDisabledError < Anthropic::Errors::PermissionDeniedError
          # @!method error_code
          #   @return [Symbol, :ip_allowlist_changes_disabled]

          # @return [Anthropic::Models::Beta::Organization::BetaIPAllowlistChangesDisabledErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaIPAllowlistChangesDisabledErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
