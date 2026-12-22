# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialHeaderParam < Anthropic::Internal::Type::BaseModel
              # @!attribute name
              #   An HTTP header name, up to 128 bytes.
              #
              #   @return [String]
              required :name, String

              # @!attribute value
              #   The header's whole value, with any scheme, as in `Bearer sk_...`. Up to 8,192
              #   bytes. Never returned.
              #
              #   @return [String]
              required :value, String, sensitive: true

              # @!method initialize(name:, value:)
              #   A header for a credential to send.
              #
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialHeaderParam}
              #   for more details.
              #
              #   @param name [String] An HTTP header name, up to 128 bytes.
              #
              #   @param value [String] The header's whole value, with any scheme, as in `Bearer sk_...`.
            end
          end
        end
      end
    end
  end
end
