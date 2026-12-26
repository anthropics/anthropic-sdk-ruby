# frozen_string_literal: true

module Anthropic
  module Models
    class BetaIPNotInAllowedRangeErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute error_code
      #
      #   @return [Symbol, :ip_not_in_allowed_range]
      required :error_code, const: :ip_not_in_allowed_range

      # @!method initialize(error_code: :ip_not_in_allowed_range)
      #   The organization's IP allowlist is enforced, and the request came from an
      #   address outside it or from an unknown address.
      #
      #   @param error_code [Symbol, :ip_not_in_allowed_range]
    end
  end
end
