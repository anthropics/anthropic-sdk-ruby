# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # The Connector Request is already approved and no member is waiting on it, so it
        # cannot be denied. Set a Connector Request Block if members should not be able to
        # ask for the connector again.
        class BetaConnectorRequestApprovedError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaConnectorRequestApprovedErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
