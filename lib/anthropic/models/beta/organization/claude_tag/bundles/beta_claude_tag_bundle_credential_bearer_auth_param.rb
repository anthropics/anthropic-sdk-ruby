# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialBearerAuthParam < Anthropic::Internal::Type::BaseModel
              # @!attribute headers
              #   The headers to send, 1 to 16.
              #
              #   @return [Array<Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialHeaderParam>]
              required :headers,
                       -> {
                         Anthropic::Internal::Type::ArrayOf[
                           Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialHeaderParam
                         ]
                       }

              # @!attribute type
              #
              #   @return [Symbol, :bearer]
              required :type, const: :bearer

              # @!method initialize(headers:, type: :bearer)
              #   Send fixed headers. Each replaces a header of the same name that the session
              #   sent.
              #
              #   @param headers [Array<Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialHeaderParam>] The headers to send, 1 to 16.
              #
              #   @param type [Symbol, :bearer]
            end
          end
        end
      end
    end
  end
end
