# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # The connector was enabled and the Connector Request approved, but its Connector
        # Request Block could not be removed. Repeat the request, or delete the block, to
        # finish.
        class BetaBlockNotRemovedError < Anthropic::Errors::ServiceUnavailableError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaBlockNotRemovedErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
