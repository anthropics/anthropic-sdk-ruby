# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaResumptionRequestChangedErrorDetails < Anthropic::Internal::Type::BaseModel
        # @!attribute error_code
        #
        #   @return [Symbol, :resumption_request_changed]
        required :error_code, const: :resumption_request_changed

        # @!method initialize(error_code: :resumption_request_changed)
        #   The request differs from the paused request in a field that it must keep, or the
        #   blocks you appended are not the complete blocks returned before the pause. The
        #   message names the first field that differs. Send the same value, or the complete
        #   blocks.
        #
        #   @param error_code [Symbol, :resumption_request_changed]
      end
    end

    BetaResumptionRequestChangedErrorDetails = Beta::BetaResumptionRequestChangedErrorDetails
  end
end
