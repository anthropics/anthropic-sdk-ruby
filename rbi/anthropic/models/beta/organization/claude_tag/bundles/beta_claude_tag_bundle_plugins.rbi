# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundlePlugins < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundlePlugins,
                    Anthropic::Internal::AnyHash
                  )
                end

              # The Bundle's identifier. Starts with `capp_`.
              sig { returns(String) }
              attr_accessor :bundle_id

              # The Plugins' identifiers, in the order the Bundle holds them. Each starts with
              # `plugin_`, except that an entry added in claude.ai can have another form. Empty
              # when it holds none.
              sig { returns(T::Array[String]) }
              attr_accessor :plugin_ids

              sig { returns(Symbol) }
              attr_accessor :type

              # The Plugins a Bundle holds, which load in the sessions that can use the Bundle.
              sig do
                params(
                  bundle_id: String,
                  plugin_ids: T::Array[String],
                  type: Symbol
                ).returns(T.attached_class)
              end
              def self.new(
                # The Bundle's identifier. Starts with `capp_`.
                bundle_id:,
                # The Plugins' identifiers, in the order the Bundle holds them. Each starts with
                # `plugin_`, except that an entry added in claude.ai can have another form. Empty
                # when it holds none.
                plugin_ids:,
                type: :bundle_plugins
              )
              end

              sig do
                override.returns(
                  {
                    bundle_id: String,
                    plugin_ids: T::Array[String],
                    type: Symbol
                  }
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
