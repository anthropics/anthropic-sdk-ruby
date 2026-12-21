# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaResumptionTokenUnusableErrorDetails < Anthropic::Internal::Type::BaseModel
        # @!attribute error_code
        #
        #   @return [Symbol, :resumption_token_unusable]
        required :error_code, const: :resumption_token_unusable

        # @!method initialize(error_code: :resumption_token_unusable)
        #   The request could not continue from `resumption.token`. To start a new turn,
        #   remove the token and the blocks you appended, or on a Thread, create a new
        #   Thread.
        #
        #   @param error_code [Symbol, :resumption_token_unusable]
      end
    end

    BetaResumptionTokenUnusableErrorDetails = Beta::BetaResumptionTokenUnusableErrorDetails
  end
end
