# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # Anthropic has no room for this External Storage at the moment. Contact your
        # Anthropic account team.
        class BetaStorageCapacityReachedError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaStorageCapacityReachedErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
