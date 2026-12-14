# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      module Plugins
        # @see Anthropic::Resources::Organization::Plugins::Shares#list
        class PluginShare < Anthropic::Internal::Type::BaseModel
          # @!attribute granted_at
          #   When the share was given; a share whose role is later changed in claude.ai is
          #   re-granted and carries the time of that change.
          #
          #   @return [Time]
          required :granted_at, Time

          # @!attribute plugin_id
          #   The Plugin's ID.
          #
          #   @return [String]
          required :plugin_id, String

          # @!attribute target
          #   Who the Plugin is shared with: `organization` (every member), `rbac_group` (one
          #   RBAC Group), or `organization_member` (one member).
          #
          #   @return [Anthropic::Models::Organization::PluginTargetOrganization, Anthropic::Models::Organization::PluginTargetRBACGroup, Anthropic::Models::Organization::PluginTargetOrganizationMember]
          required :target, union: -> { Anthropic::Organization::PluginShareTarget }

          # @!attribute type
          #   Always `plugin_share`.
          #
          #   @return [Symbol, :plugin_share]
          required :type, const: :plugin_share

          # @!method initialize(granted_at:, plugin_id:, target:, type: :plugin_share)
          #   One share the owner of a member-owned Plugin has given. Shares are read-only in
          #   this API and have no ID of their own. The Plugin's `owner` is the member who
          #   gave the share.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Organization::Plugins::PluginShare} for more details.
          #
          #   @param granted_at [Time] When the share was given; a share whose role is later changed in claude.ai is…
          #
          #   @param plugin_id [String] The Plugin's ID.
          #
          #   @param target [Anthropic::Models::Organization::PluginTargetOrganization, Anthropic::Models::Organization::PluginTargetRBACGroup, Anthropic::Models::Organization::PluginTargetOrganizationMember] Who the Plugin is shared with: `organization` (every member), `rbac_group` (one…
          #
          #   @param type [Symbol, :plugin_share] Always `plugin_share`.
        end
      end

      PluginShare = Plugins::PluginShare
    end
  end
end
