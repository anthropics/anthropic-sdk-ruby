# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      # The request differs from the paused request in a field that it must keep, or the
      # blocks you appended are not the complete blocks returned before the pause. The
      # message names the first field that differs. Send the same value, or the complete
      # blocks.
      class BetaResumptionRequestChangedError < Anthropic::Errors::BadRequestError
        # @!method error_code
        #   @return [Symbol, :resumption_request_changed]

        # @return [Anthropic::Models::Beta::BetaResumptionRequestChangedErrorDetails]
        def details
          Anthropic::Internal::Type::Converter.coerce(
            Anthropic::Beta::BetaResumptionRequestChangedErrorDetails,
            Anthropic::Internal::Util.dig(body, [:error, :details])
          )
        end
      end
    end
  end
end
