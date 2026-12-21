# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaClaudeTagCredentialsNotEnabledErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :claude_tag_credentials_not_enabled]
          required :error_code, const: :claude_tag_credentials_not_enabled

          # @!method initialize(error_code: :claude_tag_credentials_not_enabled)
          #   Bundle Credentials are not enabled for the organization. An organization owner
          #   can delete the credential in claude.ai.
          #
          #   @param error_code [Symbol, :claude_tag_credentials_not_enabled]
        end
      end
    end
  end
end
