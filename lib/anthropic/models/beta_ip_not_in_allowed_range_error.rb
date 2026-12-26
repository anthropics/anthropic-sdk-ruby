# frozen_string_literal: true

module Anthropic
  module Models
    # The organization's IP allowlist is enforced, and the request came from an
    # address outside it or from an unknown address.
    class BetaIPNotInAllowedRangeError < Anthropic::Errors::PermissionDeniedError
      # @!method error_code
      #   @return [Symbol, :ip_not_in_allowed_range]

      # @return [Anthropic::Models::BetaIPNotInAllowedRangeErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::BetaIPNotInAllowedRangeErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
