# typed: strong

module Anthropic
  module Models
    module Beta
      # With `resumption` enabled, only a token can continue this response. Send the
      # token from the paused response. If it has no token, start a new turn or disable
      # `resumption`.
      class BetaResumptionTokenRequiredError < Anthropic::Errors::BadRequestError
        sig { returns(Symbol) }
        def error_code
        end

        sig do
          returns(Anthropic::Beta::BetaResumptionTokenRequiredErrorDetails)
        end
        def details
        end
      end
    end
  end
end
