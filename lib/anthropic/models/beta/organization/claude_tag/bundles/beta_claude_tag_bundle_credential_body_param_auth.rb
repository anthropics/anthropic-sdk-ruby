# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialBodyParamAuth < Anthropic::Internal::Type::BaseModel
              # @!attribute type
              #
              #   @return [Symbol, :body_param]
              required :type, const: :body_param

              # @!method initialize(type: :body_param)
              #   A credential of the type `body_param`, which is managed in claude.ai.
              #
              #   @param type [Symbol, :body_param]
            end
          end
        end
      end
    end
  end
end
