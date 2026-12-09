# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # The update adds an entry, and the request or the Bundle would hold more than the
        # limit.
        class BetaRepositoryLimitExceededError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaRepositoryLimitExceededErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
