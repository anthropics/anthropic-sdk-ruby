# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # The request adds and removes more ranges than one request can. Make the change
        # over several requests.
        class BetaIPAllowlistTooManyChangesError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaIPAllowlistTooManyChangesErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
