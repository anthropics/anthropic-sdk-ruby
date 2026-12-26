# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # Bundle Credentials are not enabled for the organization. An organization owner
        # can delete the credential in claude.ai.
        class BetaClaudeTagCredentialsNotEnabledError < Anthropic::Errors::PermissionDeniedError
          sig { returns(Symbol) }
          def error_code
          end

          sig do
            returns(
              Anthropic::Beta::Organization::BetaClaudeTagCredentialsNotEnabledErrorDetails
            )
          end
          def details
          end
        end
      end
    end
  end
end
