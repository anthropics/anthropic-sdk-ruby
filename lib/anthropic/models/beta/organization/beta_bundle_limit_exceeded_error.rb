# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # The organization has reached the limit on Bundles.
        class BetaBundleLimitExceededError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :bundle_limit_exceeded]

          # @return [Anthropic::Models::Beta::Organization::BetaBundleLimitExceededErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaBundleLimitExceededErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
