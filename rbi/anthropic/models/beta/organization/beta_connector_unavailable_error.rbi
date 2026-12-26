# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # The connector cannot be enabled for the organization, through this API or in
        # claude.ai: for example, the connector directory no longer lists it or does not
        # offer it to the organization. Deny the Connector Request so that the members
        # waiting on it are answered.
        class BetaConnectorUnavailableError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaConnectorUnavailableErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
