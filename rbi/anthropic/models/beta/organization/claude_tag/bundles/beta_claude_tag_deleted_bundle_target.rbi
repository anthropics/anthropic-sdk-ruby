# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagDeletedBundleTarget < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagDeletedBundleTarget,
                    Anthropic::Internal::AnyHash
                  )
                end

              # @deprecated Use `bundle_target_id` instead. It always has the same value as `id`.
              #
              # The identifier the Bundle Target had.
              sig { returns(String) }
              attr_accessor :id

              # The identifier the Bundle Target had.
              sig { returns(String) }
              attr_accessor :bundle_target_id

              sig { returns(Symbol) }
              attr_accessor :type

              # Confirms that a Bundle was detached.
              sig do
                params(
                  id: String,
                  bundle_target_id: String,
                  type: Symbol
                ).returns(T.attached_class)
              end
              def self.new(
                # The identifier the Bundle Target had.
                id:,
                # The identifier the Bundle Target had.
                bundle_target_id:,
                type: :bundle_target_deleted
              )
              end

              sig do
                override.returns(
                  { id: String, bundle_target_id: String, type: Symbol }
                )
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
