# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # Anthropic sets this organization's IP allowlist, so only Anthropic support can
        # change it.
        class BetaIPAllowlistChangesDisabledError < Anthropic::Errors::PermissionDeniedError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaIPAllowlistChangesDisabledErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
