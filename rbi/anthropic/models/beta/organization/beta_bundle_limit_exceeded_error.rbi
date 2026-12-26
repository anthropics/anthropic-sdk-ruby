# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # The organization has reached the limit on Bundles.
        class BetaBundleLimitExceededError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaBundleLimitExceededErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
