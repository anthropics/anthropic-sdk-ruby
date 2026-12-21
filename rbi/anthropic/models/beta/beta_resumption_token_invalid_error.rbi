# typed: strong

module Anthropic
  module Models
    module Beta
      # `resumption.token` is malformed or was not issued by Anthropic. Send the token
      # from the paused response, unchanged.
      class BetaResumptionTokenInvalidError < Anthropic::Errors::BadRequestError
        sig { returns(Symbol) }
        def error_code
        end

        sig { returns(Anthropic::Beta::BetaResumptionTokenInvalidErrorDetails) }
        def details
        end
      end
    end
  end
end
