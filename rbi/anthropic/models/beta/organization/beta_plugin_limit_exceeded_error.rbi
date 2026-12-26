# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # The update adds an entry, and the list would hold more distinct entries than the
        # limit.
        class BetaPluginLimitExceededError < Anthropic::Errors::BadRequestError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaPluginLimitExceededErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
