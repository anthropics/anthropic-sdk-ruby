# typed: strong

module Anthropic
  module Models
    module Organization
      module Plugins
        class DeletedPluginInstallationSetting < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Organization::Plugins::DeletedPluginInstallationSetting,
                Anthropic::Internal::AnyHash
              )
            end

          # The Plugin's ID.
          sig { returns(String) }
          attr_accessor :plugin_id

          # Whose setting was removed.
          sig do
            returns(Anthropic::Organization::PluginInstallationTarget::Variants)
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
                  Anthropic::Organization::PluginTargetOrganization::OrHash,
                  Anthropic::Organization::PluginTargetRBACGroup::OrHash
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
                  Anthropic::Organization::PluginInstallationTarget::Variants,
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
