# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # Enabling the connector needs input that only claude.ai's settings can take, so
        # it cannot be enabled through this API. An owner who enables it in claude.ai
        # approves the Connector Request.
        class BetaConnectorRequiresSetupError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaConnectorRequiresSetupErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
