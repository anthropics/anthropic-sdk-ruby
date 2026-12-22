# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialHeader < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialHeader,
                    Anthropic::Internal::AnyHash
                  )
                end

              # The header's name.
              sig { returns(String) }
              attr_accessor :name

              # A header a credential sends.
              sig { params(name: String).returns(T.attached_class) }
              def self.new(
                # The header's name.
                name:
              )
              end

              sig { override.returns({ name: String }) }
              def to_hash
              end
            end
          end
        end
      end
    end
  end
end
