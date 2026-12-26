# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # Two elements of `ip_ranges` are the same network.
        class BetaIPAllowlistDuplicateRangeError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :ip_allowlist_duplicate_range]

          # @return [Anthropic::Models::Beta::Organization::BetaIPAllowlistDuplicateRangeErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaIPAllowlistDuplicateRangeErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
