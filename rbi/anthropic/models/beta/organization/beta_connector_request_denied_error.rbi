# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # The Connector Request was denied and no member is waiting on it, so it cannot be
        # approved. Enable the connector in claude.ai's settings, or remove any Connector
        # Request Block and approve after a member asks again.
        class BetaConnectorRequestDeniedError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaConnectorRequestDeniedErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
