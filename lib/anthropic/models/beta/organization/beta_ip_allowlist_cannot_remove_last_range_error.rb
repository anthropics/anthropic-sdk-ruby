# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # The list cannot be empty while it is enforced. Add a range, or turn enforcement
        # off first.
        class BetaIPAllowlistCannotRemoveLastRangeError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :ip_allowlist_cannot_remove_last_range]

          # @return [Anthropic::Models::Beta::Organization::BetaIPAllowlistCannotRemoveLastRangeErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaIPAllowlistCannotRemoveLastRangeErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
