# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialGCPIAPAuth < Anthropic::Internal::Type::BaseModel
              # @!attribute type
              #
              #   @return [Symbol, :gcp_iap]
              required :type, const: :gcp_iap

              # @!method initialize(type: :gcp_iap)
              #   A credential of the type `gcp_iap`, which is managed in claude.ai.
              #
              #   @param type [Symbol, :gcp_iap]
            end
          end
        end
      end
    end
  end
end
