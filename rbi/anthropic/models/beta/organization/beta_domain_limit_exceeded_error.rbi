# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # The Bundle holds as many Bundle Domains as it can. Only a create returns this.
        class BetaDomainLimitExceededError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaDomainLimitExceededErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
