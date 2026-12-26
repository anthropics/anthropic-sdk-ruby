# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # An added entry of `repositories` would raise read-only access that the Bundle
        # grants, and the request leaves `read_only_repositories` out.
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
