# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # The list is enforced, and the new list leaves out the address the request came
        # from.
        class BetaIPAllowlistWouldLockOutError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :ip_allowlist_would_lock_out]

          # @return [Anthropic::Models::Beta::Organization::BetaIPAllowlistWouldLockOutErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaIPAllowlistWouldLockOutErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
