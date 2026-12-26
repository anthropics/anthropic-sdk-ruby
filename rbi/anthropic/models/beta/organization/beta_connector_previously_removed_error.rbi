# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # The organization enabled this connector earlier and has since removed it, and
        # only an owner in claude.ai can enable it again, which approves the Connector
        # Request.
        class BetaConnectorPreviouslyRemovedError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaConnectorPreviouslyRemovedErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
