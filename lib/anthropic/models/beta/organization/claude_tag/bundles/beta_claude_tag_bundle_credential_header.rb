# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialHeader < Anthropic::Internal::Type::BaseModel
              # @!attribute name
              #   The header's name.
              #
              #   @return [String]
              required :name, String

              # @!method initialize(name:)
              #   A header a credential sends.
              #
              #   @param name [String] The header's name.
            end
          end
        end
      end
    end
  end
end
