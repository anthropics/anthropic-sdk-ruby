# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # An added entry names nothing available to the organization.
        class BetaRepositoryNotAvailableError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaRepositoryNotAvailableErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
