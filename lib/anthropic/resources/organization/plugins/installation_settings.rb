# frozen_string_literal: true

module Anthropic
  module Resources
    class Organization
      class Plugins
        class InstallationSettings
          # Set or change an organization-owned Plugin's installation setting for the whole
          # organization or for one RBAC Group.
          #
          # Writing the value a target already holds of its own changes nothing.
          #
          # A member-owned Plugin has shares instead of installation settings, so this path
          # returns 404 for one.
          #
          # Send a Plugin's installation-setting writes one at a time. If several writes for
          # the same Plugin arrive at the same time, the server handles them one after
          # another and can answer some of them with `503` instead of applying them. That
          # `503` carries `x-should-retry: true`, and the write is safe to repeat: wait a
          # second or two, then send it again.
          #
          # **Accepted credentials:** an Admin API key with the `write:plugins` scope.
          #
          # **Rate limit:** 60 requests per minute per organization, shared by all Plugins
          # API requests that create, change, or delete something.
          #
          # The `anthropic-beta: ce-plugins-2026-09-01` header is accepted but not required.
          # A request without it must send `anthropic-version`. The Plugins API is available
          # to Claude Enterprise organizations only. It is not available to Claude Platform
          # (Claude Console) organizations, or to organizations with HIPAA readiness
          # enabled.
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Organization::Plugins::InstallationSettingUpdateParams} for
          # more details.
          #
          # @overload update(target, plugin_id:, installation_preference:, request_options: {})
          #
          # @param target [String] Path param: The target whose setting is written: the literal `organization` for…
          #
          # @param plugin_id [String] Path param: ID of the Plugin (prefixed `plugin_`).
          #
          # @param installation_preference [Symbol, Anthropic::Models::Organization::PluginInstallationPreference] Body param: The installation setting the target is to hold for this Plugin: one…
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @raise [Anthropic::Models::SandboxEgressRestrictedError]
          #
          # @return [Anthropic::Models::Organization::Plugins::PluginInstallationSetting]
          #
          # @see Anthropic::Models::Organization::Plugins::InstallationSettingUpdateParams
          def update(target, params)
            parsed, options =
              Anthropic::Organization::Plugins::InstallationSettingUpdateParams.dump_request(params, :target)
            plugin_id =
              parsed.delete(:plugin_id) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_PLUGINS_INSTALLATION_SETTINGS_UPDATE,
              span_attributes: {
                "anthropic.organization.plugin.id" => plugin_id,
                "anthropic.organization.plugin.installation_setting.id" => target
              },
              span_route: "/v1/organizations/plugins/{plugin_id}/installation_settings/{target}",
              method: :post,
              path: ["v1/organizations/plugins/%1$s/installation_settings/%2$s", plugin_id, target],
              body: parsed,
              model: Anthropic::Organization::Plugins::PluginInstallationSetting,
              options: options
            )
          end

          # List an organization-owned Plugin's installation settings, which say which
          # members it is for, most recently created first.
          #
          # The list holds the Plugin's own organization-wide setting (absent while the
          # Plugin inherits its marketplace's default) and each RBAC Group's own setting. A
          # member-owned Plugin has shares instead, so this path returns 404 for one.
          #
          # **Accepted credentials:** an Admin API key with the `read:plugins` or
          # `read:org_audit` scope, or a Compliance Access Key with the
          # `read:compliance_org_data` scope. That scope is accepted only while the
          # Compliance API is enabled.
          #
          # **Rate limit:** 300 requests per minute for the organization the key was created
          # in (the parent organization, if the key has no organization of its own), shared
          # by all Plugins API `GET` and validation requests.
          #
          # The `anthropic-beta: ce-plugins-2026-09-01` header is accepted but not required.
          # A request without it must send `anthropic-version`. The Plugins API is available
          # to Claude Enterprise organizations only. It is not available to Claude Platform
          # (Claude Console) organizations, or to organizations with HIPAA readiness
          # enabled.
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Organization::Plugins::InstallationSettingListParams} for
          # more details.
          #
          # @overload list(plugin_id, limit: nil, organization_id: nil, page: nil, target_type: nil, request_options: {})
          #
          # @param plugin_id [String] ID of the Plugin (prefixed `plugin_`).
          #
          # @param limit [Integer] Number of items to return per page.
          #
          # @param organization_id [String, nil] For a `read:org_audit` or `read:compliance_org_data` key created for all of a…
          #
          # @param page [String, nil] Optionally set to the `next_page` token from the previous response.
          #
          # @param target_type [Symbol, Anthropic::Models::Organization::Plugins::InstallationSettingListParams::TargetType, nil] Only settings for this kind of target: `organization` (the organization-wide…
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Organization::Plugins::PluginInstallationSetting>]
          #
          # @see Anthropic::Models::Organization::Plugins::InstallationSettingListParams
          def list(plugin_id, params = {})
            parsed, options =
              Anthropic::Organization::Plugins::InstallationSettingListParams.dump_request(params, :plugin_id)
            query = Anthropic::Internal::Util.encode_query_params(parsed)
            @client.request(
              span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_PLUGINS_INSTALLATION_SETTINGS_LIST,
              span_attributes: {"anthropic.organization.plugin.id" => plugin_id},
              span_route: "/v1/organizations/plugins/{plugin_id}/installation_settings",
              span_query: %w[limit organization_id page target_type],
              method: :get,
              path: ["v1/organizations/plugins/%1$s/installation_settings", plugin_id],
              query: query,
              page: Anthropic::Internal::PageCursor,
              model: Anthropic::Organization::Plugins::PluginInstallationSetting,
              options: options
            )
          end

          # Remove an organization-owned Plugin's own installation setting for the whole
          # organization or for one RBAC Group.
          #
          # Removing the `organization` target returns the Plugin to its marketplace's
          # default installation setting and leaves the groups' settings in place. Removing
          # a group's setting makes the group's members fall back to the Plugin's
          # organization-wide setting or to the settings of their other groups.
          #
          # A target that holds no setting of its own returns 404 (a Plugin that already
          # inherits its marketplace's default holds no `organization` setting), and so does
          # a member-owned Plugin.
          #
          # A removal counts as one of the Plugin's installation-setting writes: send all of
          # those writes one at a time. If several arrive for the same Plugin at the same
          # time, the server handles them one after another and can answer some of them with
          # `503` and `x-should-retry: true` instead of applying them; wait a second or two
          # and send the removal again. A `404` on the repeat means the setting is already
          # gone.
          #
          # **Accepted credentials:** an Admin API key with the `write:plugins` scope.
          #
          # **Rate limit:** 60 requests per minute per organization, shared by all Plugins
          # API requests that create, change, or delete something.
          #
          # The `anthropic-beta: ce-plugins-2026-09-01` header is accepted but not required.
          # A request without it must send `anthropic-version`. The Plugins API is available
          # to Claude Enterprise organizations only. It is not available to Claude Platform
          # (Claude Console) organizations, or to organizations with HIPAA readiness
          # enabled.
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Organization::Plugins::InstallationSettingRemoveParams} for
          # more details.
          #
          # @overload remove(target, plugin_id:, request_options: {})
          #
          # @param target [String] The target whose own setting is removed: the literal `organization` for the…
          #
          # @param plugin_id [String] ID of the Plugin (prefixed `plugin_`).
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @raise [Anthropic::Models::SandboxEgressRestrictedError]
          #
          # @return [Anthropic::Models::Organization::Plugins::DeletedPluginInstallationSetting]
          #
          # @see Anthropic::Models::Organization::Plugins::InstallationSettingRemoveParams
          def remove(target, params)
            parsed, options =
              Anthropic::Organization::Plugins::InstallationSettingRemoveParams.dump_request(params, :target)
            plugin_id =
              parsed.delete(:plugin_id) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end
            @client.request(
              span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_PLUGINS_INSTALLATION_SETTINGS_REMOVE,
              span_attributes: {
                "anthropic.organization.plugin.id" => plugin_id,
                "anthropic.organization.plugin.installation_setting.id" => target
              },
              span_route: "/v1/organizations/plugins/{plugin_id}/installation_settings/{target}",
              method: :delete,
              path: ["v1/organizations/plugins/%1$s/installation_settings/%2$s", plugin_id, target],
              model: Anthropic::Organization::Plugins::DeletedPluginInstallationSetting,
              options: options
            )
          end

          # @api private
          #
          # @param client [Anthropic::Client]
          def initialize(client:)
            @client = client
          end
        end
      end
    end
  end
end
