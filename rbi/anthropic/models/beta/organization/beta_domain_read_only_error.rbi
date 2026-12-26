# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # The Bundle Domain is read-only.
        class BetaDomainReadOnlyError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaDomainReadOnlyErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
