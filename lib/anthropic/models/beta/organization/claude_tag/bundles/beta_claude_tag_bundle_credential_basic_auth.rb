# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialBasicAuth < Anthropic::Internal::Type::BaseModel
              # @!attribute type
              #
              #   @return [Symbol, :basic]
              required :type, const: :basic

              # @!method initialize(type: :basic)
              #   The credential sends a username and password by HTTP Basic authentication.
              #   Neither is returned.
              #
              #   @param type [Symbol, :basic]
            end
          end
        end
      end
    end
  end
end
