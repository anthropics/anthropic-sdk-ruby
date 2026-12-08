# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # An added entry would raise read-only access that the Bundle grants. Read-only
        # access is changed in claude.ai.
        class BetaRepositoryReadOnlyError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaRepositoryReadOnlyErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
