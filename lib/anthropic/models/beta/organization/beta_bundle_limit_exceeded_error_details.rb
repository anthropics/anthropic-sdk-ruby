# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaBundleLimitExceededErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :bundle_limit_exceeded]
          required :error_code, const: :bundle_limit_exceeded

          # @!method initialize(error_code: :bundle_limit_exceeded)
          #   The organization has reached the limit on Bundles.
          #
          #   @param error_code [Symbol, :bundle_limit_exceeded]
        end
      end
    end
  end
end
