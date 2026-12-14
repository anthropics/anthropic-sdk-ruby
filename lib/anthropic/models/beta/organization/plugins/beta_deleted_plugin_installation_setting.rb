# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Plugins
          # @see Anthropic::Resources::Beta::Organization::Plugins::InstallationSettings#remove
          class BetaDeletedPluginInstallationSetting < Anthropic::Internal::Type::BaseModel
            # @!attribute plugin_id
            #   The Plugin's ID.
            #
            #   @return [String]
            required :plugin_id, String

            # @!attribute target
            #   Whose setting was removed.
            #
            #   @return [Anthropic::Models::Beta::Organization::BetaPluginTargetOrganization, Anthropic::Models::Beta::Organization::BetaPluginTargetRBACGroup]
            required :target, union: -> { Anthropic::Beta::Organization::BetaPluginInstallationTarget }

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
            #   @param target [Anthropic::Models::Beta::Organization::BetaPluginTargetOrganization, Anthropic::Models::Beta::Organization::BetaPluginTargetRBACGroup] Whose setting was removed.
            #
            #   @param type [Symbol, :plugin_installation_setting_deleted] Always `plugin_installation_setting_deleted`.
          end
        end
      end
    end
  end
end
