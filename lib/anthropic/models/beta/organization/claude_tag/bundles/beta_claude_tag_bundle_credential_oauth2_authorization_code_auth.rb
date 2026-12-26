# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialOAuth2AuthorizationCodeAuth < Anthropic::Internal::Type::BaseModel
              # @!attribute type
              #
              #   @return [Symbol, :oauth2_authorization_code]
              required :type, const: :oauth2_authorization_code

              # @!method initialize(type: :oauth2_authorization_code)
              #   A credential of the type `oauth2_authorization_code`, which is managed in
              #   claude.ai.
              #
              #   @param type [Symbol, :oauth2_authorization_code]
            end
          end
        end
      end
    end
  end
end
