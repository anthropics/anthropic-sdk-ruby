# typed: strong

module Anthropic
  module Models
    module Beta
      # The request could not continue from `resumption.token`. To start a new turn,
      # remove the token and the blocks you appended, or on a Thread, create a new
      # Thread.
      class BetaResumptionTokenUnusableError < Anthropic::Errors::BadRequestError
        sig { returns(Symbol) }
        def error_code
        end

        sig do
          returns(Anthropic::Beta::BetaResumptionTokenUnusableErrorDetails)
        end
        def details
        end
      end
    end
  end
end
