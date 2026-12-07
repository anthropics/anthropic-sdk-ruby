# typed: strong

module Anthropic
  module Models
    module Beta
      module UserProfiles
        # The version's file has been retired. List the versions again and download the
        # newest.
        class BetaEligibilityListFileRetiredError < Anthropic::Errors::NotFoundError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::UserProfiles::BetaEligibilityListFileRetiredErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
