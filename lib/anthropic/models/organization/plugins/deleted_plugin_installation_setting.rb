# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      module Plugins
        # @see Anthropic::Resources::Organization::Plugins::InstallationSettings#remove
        class DeletedPluginInstallationSetting < Anthropic::Internal::Type::BaseModel
          # @!attribute plugin_id
          #   The Plugin's ID.
          #
          #   @return [String]
          required :plugin_id, String

          # @!attribute target
          #   Whose setting was removed.
          #
          #   @return [Anthropic::Models::Organization::PluginTargetOrganization, Anthropic::Models::Organization::PluginTargetRBACGroup]
          required :target, union: -> { Anthropic::Organization::PluginInstallationTarget }

          # @!attribute type
          #   Always `plugin_installation_setting_deleted`.
          #
          #   @return [Symbol, :plugin_installation_setting_deleted]
          required :type, const: :plugin_installation_setting_deleted

          # @!method initialize(plugin_id:, target:, type: :plugin_installation_setting_deleted)
          #   Confirmation that one target's installation setting was removed, naming the
          #   Plugin and the target in place of an ID.
          #
          #   @param plugin_id [String] The Plugin's ID.
          #
          #   @param target [Anthropic::Models::Organization::PluginTargetOrganization, Anthropic::Models::Organization::PluginTargetRBACGroup] Whose setting was removed.
          #
          #   @param type [Symbol, :plugin_installation_setting_deleted] Always `plugin_installation_setting_deleted`.
        end
      end
    end
  end
end
