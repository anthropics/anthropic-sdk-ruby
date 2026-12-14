# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # An added entry of `read_only_repositories` names a repository that the Bundle
        # grants write access to, and the request leaves `repositories` out.
        class BetaRepositoryWritableError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaRepositoryWritableErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
