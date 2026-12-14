# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      module Plugins
        # @see Anthropic::Resources::Organization::Plugins::InstallationSettings#update
        class PluginInstallationSetting < Anthropic::Internal::Type::BaseModel
          # @!attribute created_at
          #   When the target was first given a setting for this Plugin.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute installation_preference
          #   The setting the target holds for this Plugin. One of `required`, `auto_install`,
          #   `available`, `not_available`; a value this API does not yet name is returned as
          #   stored.
          #
          #   @return [Symbol, Anthropic::Models::Organization::PluginInstallationPreference]
          required :installation_preference,
                   enum: -> { Anthropic::Organization::PluginInstallationPreference }

          # @!attribute plugin_id
          #   The Plugin's ID.
          #
          #   @return [String]
          required :plugin_id, String

          # @!attribute target
          #   Whose setting this is: `organization` (the Plugin's own organization-wide
          #   setting) or `rbac_group` (one RBAC Group's own setting).
          #
          #   @return [Anthropic::Models::Organization::PluginTargetOrganization, Anthropic::Models::Organization::PluginTargetRBACGroup]
          required :target, union: -> { Anthropic::Organization::PluginInstallationTarget }

          # @!attribute type
          #   Always `plugin_installation_setting`.
          #
          #   @return [Symbol, :plugin_installation_setting]
          required :type, const: :plugin_installation_setting

          # @!attribute updated_at
          #   When its setting last changed.
          #
          #   @return [Time]
          required :updated_at, Time

          # @!method initialize(created_at:, installation_preference:, plugin_id:, target:, updated_at:, type: :plugin_installation_setting)
          #   The installation setting an organization-owned Plugin holds for one target. It
          #   has no ID of its own: it is addressed by the Plugin's ID and the target.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Organization::Plugins::PluginInstallationSetting} for more
          #   details.
          #
          #   @param created_at [Time] When the target was first given a setting for this Plugin.
          #
          #   @param installation_preference [Symbol, Anthropic::Models::Organization::PluginInstallationPreference] The setting the target holds for this Plugin.
          #
          #   @param plugin_id [String] The Plugin's ID.
          #
          #   @param target [Anthropic::Models::Organization::PluginTargetOrganization, Anthropic::Models::Organization::PluginTargetRBACGroup] Whose setting this is: `organization` (the Plugin's own organization-wide…
          #
          #   @param updated_at [Time] When its setting last changed.
          #
          #   @param type [Symbol, :plugin_installation_setting] Always `plugin_installation_setting`.
        end
      end

      PluginInstallationSetting = Plugins::PluginInstallationSetting
    end
  end
end
