# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # Another Bundle Domain of the Bundle has the same `match` and `action`.
        class BetaDomainAlreadyExistsError < Anthropic::Errors::ConflictError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaDomainAlreadyExistsErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
