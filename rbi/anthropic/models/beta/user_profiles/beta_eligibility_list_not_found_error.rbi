# typed: strong

module Anthropic
  module Models
    module Beta
      module UserProfiles
        # No version of an eligibility list that the organization can read has this ID.
        class BetaEligibilityListNotFoundError < Anthropic::Errors::NotFoundError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::UserProfiles::BetaEligibilityListNotFoundErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
