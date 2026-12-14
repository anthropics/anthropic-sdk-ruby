# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      module Plugins
        # @see Anthropic::Resources::Organization::Plugins::InstallationSettings#remove
        class InstallationSettingRemoveParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          # @!attribute plugin_id
          #   ID of the Plugin (prefixed `plugin_`).
          #
          #   @return [String]
          required :plugin_id, String

          # @!attribute target
          #   The target whose own setting is removed: the literal `organization` for the
          #   Plugin's organization-wide setting, or an RBAC Group's ID (prefixed
          #   `rbac_group_`) for that group's own setting. Removing the `organization` setting
          #   returns the Plugin to its marketplace's default.
          #
          #   @return [String]
          required :target, String

          # @!method initialize(plugin_id:, target:, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Organization::Plugins::InstallationSettingRemoveParams} for
          #   more details.
          #
          #   @param plugin_id [String] ID of the Plugin (prefixed `plugin_`).
          #
          #   @param target [String] The target whose own setting is removed: the literal `organization` for the…
          #
          #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
