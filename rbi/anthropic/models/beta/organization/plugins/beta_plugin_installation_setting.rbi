# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Plugins
          class BetaPluginInstallationSetting < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::Plugins::BetaPluginInstallationSetting,
                  Anthropic::Internal::AnyHash
                )
              end

            # When the target was first given a setting for this Plugin.
            sig { returns(Time) }
            attr_accessor :created_at

            # The setting the target holds for this Plugin. One of `required`, `auto_install`,
            # `available`, `not_available`; a value this API does not yet name is returned as
            # stored.
            sig do
              returns(
                Anthropic::Beta::Organization::BetaPluginInstallationPreference::TaggedSymbol
              )
            end
            attr_accessor :installation_preference

            # The Plugin's ID.
            sig { returns(String) }
            attr_accessor :plugin_id

            # Whose setting this is: `organization` (the Plugin's own organization-wide
            # setting) or `rbac_group` (one RBAC Group's own setting).
            sig do
              returns(
                Anthropic::Beta::Organization::BetaPluginInstallationTarget::Variants
              )
            end
            attr_accessor :target

            # Always `plugin_installation_setting`.
            sig { returns(Symbol) }
            attr_accessor :type

            # When its setting last changed.
            sig { returns(Time) }
            attr_accessor :updated_at

            # The installation setting an organization-owned Plugin holds for one target. It
            # has no ID of its own: it is addressed by the Plugin's ID and the target.
            sig do
              params(
                created_at: Time,
                installation_preference:
                  Anthropic::Beta::Organization::BetaPluginInstallationPreference::OrSymbol,
                plugin_id: String,
                target:
                  T.any(
                    Anthropic::Beta::Organization::BetaPluginTargetOrganization::OrHash,
                    Anthropic::Beta::Organization::BetaPluginTargetRBACGroup::OrHash
                  ),
                updated_at: Time,
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # When the target was first given a setting for this Plugin.
              created_at:,
              # The setting the target holds for this Plugin. One of `required`, `auto_install`,
              # `available`, `not_available`; a value this API does not yet name is returned as
              # stored.
              installation_preference:,
              # The Plugin's ID.
              plugin_id:,
              # Whose setting this is: `organization` (the Plugin's own organization-wide
              # setting) or `rbac_group` (one RBAC Group's own setting).
              target:,
              # When its setting last changed.
              updated_at:,
              # Always `plugin_installation_setting`.
              type: :plugin_installation_setting
            )
            end

            sig do
              override.returns(
                {
                  created_at: Time,
                  installation_preference:
                    Anthropic::Beta::Organization::BetaPluginInstallationPreference::TaggedSymbol,
                  plugin_id: String,
                  target:
                    Anthropic::Beta::Organization::BetaPluginInstallationTarget::Variants,
                  type: Symbol,
                  updated_at: Time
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
