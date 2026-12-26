# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlistWouldLockOutErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute current_ip
          #   The address the request came from.
          #
          #   @return [String]
          required :current_ip, String

          # @!attribute error_code
          #
          #   @return [Symbol, :ip_allowlist_would_lock_out]
          required :error_code, const: :ip_allowlist_would_lock_out

          # @!method initialize(current_ip:, error_code: :ip_allowlist_would_lock_out)
          #   The list is enforced, and the new list leaves out the address the request came
          #   from.
          #
          #   @param current_ip [String] The address the request came from.
          #
          #   @param error_code [Symbol, :ip_allowlist_would_lock_out]
        end
      end
    end
  end
end
