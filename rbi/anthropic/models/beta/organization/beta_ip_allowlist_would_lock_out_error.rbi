# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # The list is enforced, and the new list leaves out the address the request came
        # from.
        class BetaIPAllowlistWouldLockOutError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaIPAllowlistWouldLockOutErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
