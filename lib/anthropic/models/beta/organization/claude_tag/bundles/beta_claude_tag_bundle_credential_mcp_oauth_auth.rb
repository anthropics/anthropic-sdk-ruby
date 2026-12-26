# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialMCPOAuthAuth < Anthropic::Internal::Type::BaseModel
              # @!attribute type
              #
              #   @return [Symbol, :mcp_oauth]
              required :type, const: :mcp_oauth

              # @!method initialize(type: :mcp_oauth)
              #   A credential of the type `mcp_oauth`, which is managed in claude.ai.
              #
              #   @param type [Symbol, :mcp_oauth]
            end
          end
        end
      end
    end
  end
end
