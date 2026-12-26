# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlistTooManyRangesErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :ip_allowlist_too_many_ranges]
          required :error_code, const: :ip_allowlist_too_many_ranges

          # @!attribute max_ranges
          #   The most ranges the list can hold.
          #
          #   @return [Integer]
          required :max_ranges, Integer

          # @!method initialize(max_ranges:, error_code: :ip_allowlist_too_many_ranges)
          #   The list would grow past the most ranges it can hold.
          #
          #   @param max_ranges [Integer] The most ranges the list can hold.
          #
          #   @param error_code [Symbol, :ip_allowlist_too_many_ranges]
        end
      end
    end
  end
end
