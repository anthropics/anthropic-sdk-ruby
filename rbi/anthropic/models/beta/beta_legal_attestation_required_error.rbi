# typed: strong

module Anthropic
  module Models
    module Beta
      # The organization must accept legal terms each time it enables a connector, which
      # only a signed-in owner can do, so the connector cannot be enabled through this
      # API. An owner who enables it in claude.ai approves the Connector Request.
      class BetaLegalAttestationRequiredError < Anthropic::Errors::BadRequestError
        sig { returns(Symbol) }
        def error_code
        end

        sig do
          returns(Anthropic::Beta::BetaLegalAttestationRequiredErrorDetails)
        end
        def details
        end
      end
    end
  end
end
