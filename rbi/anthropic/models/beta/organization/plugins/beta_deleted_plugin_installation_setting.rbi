# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Plugins
          class BetaDeletedPluginInstallationSetting < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::Plugins::BetaDeletedPluginInstallationSetting,
                  Anthropic::Internal::AnyHash
                )
              end

            # The Plugin's ID.
            sig { returns(String) }
            attr_accessor :plugin_id

            # Whose setting was removed.
            sig do
              returns(
                Anthropic::Beta::Organization::BetaPluginInstallationTarget::Variants
              )
            end
            attr_accessor :target

            # Always `plugin_installation_setting_deleted`.
            sig { returns(Symbol) }
            attr_accessor :type

            # Confirmation that one target's installation setting was removed, naming the
            # Plugin and the target in place of an ID.
            sig do
              params(
                plugin_id: String,
                target:
                  T.any(
                    Anthropic::Beta::Organization::BetaPluginTargetOrganization::OrHash,
                    Anthropic::Beta::Organization::BetaPluginTargetRBACGroup::OrHash
                  ),
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # The Plugin's ID.
              plugin_id:,
              # Whose setting was removed.
              target:,
              # Always `plugin_installation_setting_deleted`.
              type: :plugin_installation_setting_deleted
            )
            end

            sig do
              override.returns(
                {
                  plugin_id: String,
                  target:
                    Anthropic::Beta::Organization::BetaPluginInstallationTarget::Variants,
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
