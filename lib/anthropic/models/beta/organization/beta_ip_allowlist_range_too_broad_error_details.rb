# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlistRangeTooBroadErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :ip_allowlist_range_too_broad]
          required :error_code, const: :ip_allowlist_range_too_broad

          # @!attribute ip_range
          #   The range, normalized.
          #
          #   @return [String]
          required :ip_range, String

          # @!attribute min_prefix_length
          #   The shortest prefix accepted for the range's IP version.
          #
          #   @return [Integer]
          required :min_prefix_length, Integer

          # @!method initialize(ip_range:, min_prefix_length:, error_code: :ip_allowlist_range_too_broad)
          #   A range the request adds is broader than the API accepts.
          #
          #   @param ip_range [String] The range, normalized.
          #
          #   @param min_prefix_length [Integer] The shortest prefix accepted for the range's IP version.
          #
          #   @param error_code [Symbol, :ip_allowlist_range_too_broad]
        end
      end
    end
  end
end
