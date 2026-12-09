# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlistCannotRemoveLastRangeErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :ip_allowlist_cannot_remove_last_range]
          required :error_code, const: :ip_allowlist_cannot_remove_last_range

          # @!method initialize(error_code: :ip_allowlist_cannot_remove_last_range)
          #   The list cannot be empty while it is enforced. Add a range, or turn enforcement
          #   off first.
          #
          #   @param error_code [Symbol, :ip_allowlist_cannot_remove_last_range]
        end
      end
    end
  end
end
