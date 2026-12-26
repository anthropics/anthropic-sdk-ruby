# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlistVersionMismatchErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :ip_allowlist_version_mismatch]
          required :error_code, const: :ip_allowlist_version_mismatch

          # @!method initialize(error_code: :ip_allowlist_version_mismatch)
          #   The list has changed since `ip_ranges_version` was read, so nothing was saved.
          #   Read the list again.
          #
          #   @param error_code [Symbol, :ip_allowlist_version_mismatch]
        end
      end
    end
  end
end
