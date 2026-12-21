# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagDeletedBundleCredential < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagDeletedBundleCredential,
                    Anthropic::Internal::AnyHash
                  )
                end

              # The identifier the credential had.
              sig { returns(String) }
              attr_accessor :bundle_credential_id

              sig { returns(Symbol) }
              attr_accessor :type

              # Confirms that a credential was deleted.
              sig do
                params(bundle_credential_id: String, type: Symbol).returns(
                  T.attached_class
                )
              end
              def self.new(
                # The identifier the credential had.
                bundle_credential_id:,
                type: :bundle_credential_deleted
              )
              end

              sig do
                override.returns({ bundle_credential_id: String, type: Symbol })
              end
              def to_hash
              end
            end
          end
        end
      end
    end
  end
end
