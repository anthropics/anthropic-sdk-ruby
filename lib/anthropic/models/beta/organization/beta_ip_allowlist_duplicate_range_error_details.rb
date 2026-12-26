# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlistDuplicateRangeErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :ip_allowlist_duplicate_range]
          required :error_code, const: :ip_allowlist_duplicate_range

          # @!attribute ip_range
          #   The network, normalized.
          #
          #   @return [String]
          required :ip_range, String

          # @!method initialize(ip_range:, error_code: :ip_allowlist_duplicate_range)
          #   Two elements of `ip_ranges` are the same network.
          #
          #   @param ip_range [String] The network, normalized.
          #
          #   @param error_code [Symbol, :ip_allowlist_duplicate_range]
        end
      end
    end
  end
end
