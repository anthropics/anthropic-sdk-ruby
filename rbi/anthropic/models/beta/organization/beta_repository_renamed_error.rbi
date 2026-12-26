# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # An added entry is a former name of a repository that is available to the
        # organization.
        class BetaRepositoryRenamedError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaRepositoryRenamedErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
