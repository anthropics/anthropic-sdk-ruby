# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # The list would grow past the most ranges it can hold.
        class BetaIPAllowlistTooManyRangesError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :ip_allowlist_too_many_ranges]

          # @return [Anthropic::Models::Beta::Organization::BetaIPAllowlistTooManyRangesErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaIPAllowlistTooManyRangesErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
