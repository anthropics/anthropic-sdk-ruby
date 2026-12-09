# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # The list has changed since `ip_ranges_version` was read, so nothing was saved.
        # Read the list again.
        class BetaIPAllowlistVersionMismatchError < Anthropic::Errors::ConflictError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaIPAllowlistVersionMismatchErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
