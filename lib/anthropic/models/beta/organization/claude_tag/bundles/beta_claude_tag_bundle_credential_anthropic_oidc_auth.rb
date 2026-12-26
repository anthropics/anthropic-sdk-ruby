# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialAnthropicOIDCAuth < Anthropic::Internal::Type::BaseModel
              # @!attribute type
              #
              #   @return [Symbol, :anthropic_oidc]
              required :type, const: :anthropic_oidc

              # @!method initialize(type: :anthropic_oidc)
              #   A credential of the type `anthropic_oidc`, which is managed in claude.ai.
              #
              #   @param type [Symbol, :anthropic_oidc]
            end
          end
        end
      end
    end
  end
end
