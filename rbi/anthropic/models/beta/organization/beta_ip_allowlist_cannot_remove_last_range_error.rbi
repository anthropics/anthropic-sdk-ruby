# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # The list cannot be empty while it is enforced. Add a range, or turn enforcement
        # off first.
        class BetaIPAllowlistCannotRemoveLastRangeError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaIPAllowlistCannotRemoveLastRangeErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
