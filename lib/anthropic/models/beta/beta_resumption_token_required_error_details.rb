# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaResumptionTokenRequiredErrorDetails < Anthropic::Internal::Type::BaseModel
        # @!attribute error_code
        #
        #   @return [Symbol, :resumption_token_required]
        required :error_code, const: :resumption_token_required

        # @!method initialize(error_code: :resumption_token_required)
        #   With `resumption` enabled, only a token can continue this response. Send the
        #   token from the paused response. If it has no token, start a new turn or disable
        #   `resumption`.
        #
        #   @param error_code [Symbol, :resumption_token_required]
      end
    end

    BetaResumptionTokenRequiredErrorDetails = Beta::BetaResumptionTokenRequiredErrorDetails
  end
end
