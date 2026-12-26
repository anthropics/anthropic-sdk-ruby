# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # Bundle Credentials are not enabled for the organization. An organization owner
        # can delete the credential in claude.ai.
        class BetaClaudeTagCredentialsNotEnabledError < Anthropic::Errors::PermissionDeniedError
          # @!method error_code
          #   @return [Symbol, :claude_tag_credentials_not_enabled]

          # @return [Anthropic::Models::Beta::Organization::BetaClaudeTagCredentialsNotEnabledErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaClaudeTagCredentialsNotEnabledErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
