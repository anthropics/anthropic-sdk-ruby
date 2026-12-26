# typed: strong

module Anthropic
  module Models
    module Organization
      PluginShare = Plugins::PluginShare

      module Plugins
        class PluginShare < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Organization::Plugins::PluginShare,
                Anthropic::Internal::AnyHash
              )
            end

          # When the share was given; a share whose role is later changed in claude.ai is
          # re-granted and carries the time of that change.
          sig { returns(Time) }
          attr_accessor :granted_at

          # The Plugin's ID.
          sig { returns(String) }
          attr_accessor :plugin_id

          # Who the Plugin is shared with: `organization` (every member), `rbac_group` (one
          # RBAC Group), or `organization_member` (one member).
          sig { returns(Anthropic::Organization::PluginShareTarget::Variants) }
          attr_accessor :target

          # Always `plugin_share`.
          sig { returns(Symbol) }
          attr_accessor :type

          # One share the owner of a member-owned Plugin has given. Shares are read-only in
          # this API and have no ID of their own. The Plugin's `owner` is the member who
          # gave the share.
          sig do
            params(
              granted_at: Time,
              plugin_id: String,
              target:
                T.any(
                  Anthropic::Organization::PluginTargetOrganization::OrHash,
                  Anthropic::Organization::PluginTargetRBACGroup::OrHash,
                  Anthropic::Organization::PluginTargetOrganizationMember::OrHash
                ),
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # When the share was given; a share whose role is later changed in claude.ai is
            # re-granted and carries the time of that change.
            granted_at:,
            # The Plugin's ID.
            plugin_id:,
            # Who the Plugin is shared with: `organization` (every member), `rbac_group` (one
            # RBAC Group), or `organization_member` (one member).
            target:,
            # Always `plugin_share`.
            type: :plugin_share
          )
          end

          sig do
            override.returns(
              {
                granted_at: Time,
                plugin_id: String,
                target: Anthropic::Organization::PluginShareTarget::Variants,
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
