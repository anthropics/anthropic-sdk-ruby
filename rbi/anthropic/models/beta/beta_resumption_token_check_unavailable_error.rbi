# typed: strong

module Anthropic
  module Models
    module Beta
      # The server cannot check `resumption.token`, for a temporary reason. The token
      # stays usable. Send the same request again.
      class BetaResumptionTokenCheckUnavailableError < Anthropic::Errors::OverloadedError
        sig { returns(Symbol) }
        def error_code
        end

        sig do
          returns(
            Anthropic::Beta::BetaResumptionTokenCheckUnavailableErrorDetails
          )
        end
        def details
        end
      end
    end
  end
end
