# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialBearerAuth < Anthropic::Internal::Type::BaseModel
              # @!attribute headers
              #   The headers it sends. Their values are never returned.
              #
              #   @return [Array<Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialHeader>]
              required :headers,
                       -> {
                         Anthropic::Internal::Type::ArrayOf[
                           Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialHeader
                         ]
                       }

              # @!attribute type
              #
              #   @return [Symbol, :bearer]
              required :type, const: :bearer

              # @!method initialize(headers:, type: :bearer)
              #   The credential sends fixed headers.
              #
              #   @param headers [Array<Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialHeader>] The headers it sends. Their values are never returned.
              #
              #   @param type [Symbol, :bearer]
            end
          end
        end
      end
    end
  end
end
