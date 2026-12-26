# typed: strong

module Anthropic
  module Models
    module Beta
      # The request differs from the paused request in a field that it must keep, or the
      # blocks you appended are not the complete blocks returned before the pause. The
      # message names the first field that differs. Send the same value, or the complete
      # blocks.
      class BetaResumptionRequestChangedError < Anthropic::Errors::BadRequestError
        sig { returns(Symbol) }
        def error_code
        end

        sig do
          returns(Anthropic::Beta::BetaResumptionRequestChangedErrorDetails)
        end
        def details
        end
      end
    end
  end
end
