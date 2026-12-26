# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialHeaderParam < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialHeaderParam,
                    Anthropic::Internal::AnyHash
                  )
                end

              # An HTTP header name, up to 128 bytes.
              sig { returns(String) }
              attr_accessor :name

              # The header's whole value, with any scheme, as in `Bearer sk_...`. Up to 8,192
              # bytes. Never returned.
              sig { returns(String) }
              attr_accessor :value

              # A header for a credential to send.
              sig do
                params(name: String, value: String).returns(T.attached_class)
              end
              def self.new(
                # An HTTP header name, up to 128 bytes.
                name:,
                # The header's whole value, with any scheme, as in `Bearer sk_...`. Up to 8,192
                # bytes. Never returned.
                value:
              )
              end

              sig { override.returns({ name: String, value: String }) }
              def to_hash
              end
            end
          end
        end
      end
    end
  end
end
