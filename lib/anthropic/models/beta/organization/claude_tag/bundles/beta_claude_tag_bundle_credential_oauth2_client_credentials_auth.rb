# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialOAuth2ClientCredentialsAuth < Anthropic::Internal::Type::BaseModel
              # @!attribute type
              #
              #   @return [Symbol, :oauth2_client_credentials]
              required :type, const: :oauth2_client_credentials

              # @!method initialize(type: :oauth2_client_credentials)
              #   A credential of the type `oauth2_client_credentials`, which is managed in
              #   claude.ai.
              #
              #   @param type [Symbol, :oauth2_client_credentials]
            end
          end
        end
      end
    end
  end
end
