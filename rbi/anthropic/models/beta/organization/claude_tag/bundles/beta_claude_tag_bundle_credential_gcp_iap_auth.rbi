# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialGCPIAPAuth < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPIAPAuth,
                    Anthropic::Internal::AnyHash
                  )
                end

              sig { returns(Symbol) }
              attr_accessor :type

              # A credential of the type `gcp_iap`, which is managed in claude.ai.
              sig { params(type: Symbol).returns(T.attached_class) }
              def self.new(type: :gcp_iap)
              end

              sig { override.returns({ type: Symbol }) }
              def to_hash
              end
            end
          end
        end
      end
    end
  end
end
