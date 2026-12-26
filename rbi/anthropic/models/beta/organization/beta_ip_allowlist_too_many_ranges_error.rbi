# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # The list would grow past the most ranges it can hold.
        class BetaIPAllowlistTooManyRangesError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaIPAllowlistTooManyRangesErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
