# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagDeletedBundleDomain < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagDeletedBundleDomain,
                    Anthropic::Internal::AnyHash
                  )
                end

              # The identifier the Bundle Domain had.
              sig { returns(String) }
              attr_accessor :bundle_domain_id

              sig { returns(Symbol) }
              attr_accessor :type

              # Confirms that a Bundle Domain was deleted.
              sig do
                params(bundle_domain_id: String, type: Symbol).returns(
                  T.attached_class
                )
              end
              def self.new(
                # The identifier the Bundle Domain had.
                bundle_domain_id:,
                type: :bundle_domain_deleted
              )
              end

              sig do
                override.returns({ bundle_domain_id: String, type: Symbol })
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
