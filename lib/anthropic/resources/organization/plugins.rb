# frozen_string_literal: true

module Anthropic
  module Resources
    class Organization
      class Plugins
        # @return [Anthropic::Resources::Organization::Plugins::Versions]
        attr_reader :versions

        # @return [Anthropic::Resources::Organization::Plugins::InstallationSettings]
        attr_reader :installation_settings

        # @return [Anthropic::Resources::Organization::Plugins::Shares]
        attr_reader :shares

        # Create an organization-owned Plugin and its first version by uploading the
        # version's files.
        #
        # The upload is `multipart/form-data`: the version's files (`files`, each part
        # sent as `files[]`), with an optional `marketplace_id` and `release_notes`. The
        # manifest's `name` becomes the Plugin's `name`, and `display_name`, `description`
        # and `manifest_version` come from the manifest too.
        #
        # `name` may contain lowercase letters (from any alphabet), digits, and hyphens,
        # up to 64 characters. Uppercase letters, spaces, underscores, and other
        # punctuation are rejected.
        #
        # The `name` must be unique within the marketplace: a name already taken returns a
        # 409 with `error_code` `plugin_name_taken` and, when a Plugin holds it, that
        # Plugin's ID in `details.plugin_id`. A Plugin going into the organization's
        # library marketplace is also refused with a 409 when one of its skills has the
        # name of an organization skill that this API does not list: `error_code`
        # `skill_name_taken`, with that name in `details.skill_name`; rename the skill, or
        # remove the organization skill in claude.ai. A 503 with `error_code`
        # `registration_pending` means the Plugin and its version were stored (their IDs
        # are in `details`) but are not yet usable in claude.ai: do not retry the create
        # (the retry would return `plugin_name_taken`); create a version on the stored
        # Plugin instead, which completes it.
        #
        # For a worked example, see
        # [Create a plugin](/docs/en/manage-claude/plugins-api#create-a-plugin) in the
        # Plugins API guide.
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
        # {Anthropic::Models::Organization::PluginCreateParams} for more details.
        #
        # @overload create(files:, marketplace_id: nil, release_notes: nil, request_options: {})
        #
        # @param files [Array<Pathname, StringIO, IO, String, Anthropic::FilePart>] The version's files: one part per file, the part's filename being the file's…
        #
        # @param marketplace_id [String] ID of the organization-owned plugin marketplace to create the Plugin in…
        #
        # @param release_notes [String] Release notes stored with the version and shown in its version history in…
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @raise [Anthropic::Models::CMEKKeyDisabledError]
        # @raise [Anthropic::Models::CMEKKeyNetworkBlockedError]
        # @raise [Anthropic::Models::UnsupportedCharsetError]
        # @raise [Anthropic::Models::SandboxEgressRestrictedError]
        # @raise [Anthropic::Models::Organization::PluginNameTakenError]
        # @raise [Anthropic::Models::SkillNameTakenError]
        # @raise [Anthropic::Models::Organization::RegistrationPendingError]
        #
        # @return [Anthropic::Models::Organization::Plugin]
        #
        # @see Anthropic::Models::Organization::PluginCreateParams
        def create(params)
          parsed, options = Anthropic::Organization::PluginCreateParams.dump_request(params)
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_PLUGINS_CREATE,
            span_created_id: "anthropic.organization.plugin.id",
            span_route: "/v1/organizations/plugins",
            method: :post,
            path: "v1/organizations/plugins",
            headers: {"content-type" => "multipart/form-data"},
            body: parsed,
            model: Anthropic::Organization::Plugin,
            options: options
          )
        end

        # Retrieve a Plugin by ID.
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
        # {Anthropic::Models::Organization::PluginRetrieveParams} for more details.
        #
        # @overload retrieve(plugin_id, organization_id: nil, request_options: {})
        #
        # @param plugin_id [String] ID of the Plugin (prefixed `plugin_`).
        #
        # @param organization_id [String, nil] For a `read:org_audit` or `read:compliance_org_data` key created for all of a…
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Models::Organization::Plugin]
        #
        # @see Anthropic::Models::Organization::PluginRetrieveParams
        def retrieve(plugin_id, params = {})
          parsed, options = Anthropic::Organization::PluginRetrieveParams.dump_request(params, :plugin_id)
          query = Anthropic::Internal::Util.encode_query_params(parsed)
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_PLUGINS_RETRIEVE,
            span_attributes: {"anthropic.organization.plugin.id" => plugin_id},
            span_route: "/v1/organizations/plugins/{plugin_id}",
            span_query: %w[organization_id],
            method: :get,
            path: ["v1/organizations/plugins/%1$s", plugin_id],
            query: query,
            model: Anthropic::Organization::Plugin,
            options: options
          )
        end

        # Change which stored version of an organization-owned Plugin is served to
        # members, for example to roll back to an earlier one. This pins the served
        # version: later uploads through this API are stored but no longer change what is
        # served, and pinning cannot currently be undone, here or in claude.ai.
        #
        # A version from claude.ai might still change what is served: see
        # [Versions and the served version](/docs/en/manage-claude/plugins-api#versions-and-the-served-version)
        # in the Plugins API guide.
        #
        # Pass the version as `served_version_id`: an earlier one to roll back, a later
        # one to start serving a version that was stored without being served, or the one
        # already served to pin it without changing what is served. No new version is
        # created.
        #
        # When the organization has content scanning enabled, a version whose
        # `content_scan.status` is `processing` is refused with a 409 (`error_code`
        # `scan_pending`; retry once the scan finishes). A version whose
        # `content_scan.status` is `errored`, or whose `content_scan.assessment` is `fail`
        # or `unknown`, is refused with a 400 (`error_code` `scan_failed`); a `warn` is
        # accepted. If the scan outcome cannot be read at that moment, the request fails
        # with a retryable 503 instead. When the Plugin is in the organization's library
        # marketplace, a version other than the one served is also refused with a 409 when
        # it would add a skill with the name of an organization skill that this API does
        # not list: `error_code` `skill_name_taken`, with that name in
        # `details.skill_name`. A member-owned Plugin cannot be updated here (403).
        #
        # This endpoint does not write installation settings; they are written at
        # `/v1/organizations/plugins/{plugin_id}/installation_settings/{target}`.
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
        # {Anthropic::Models::Organization::PluginUpdateParams} for more details.
        #
        # @overload update(plugin_id, served_version_id:, request_options: {})
        #
        # @param plugin_id [String] ID of the Plugin (prefixed `plugin_`).
        #
        # @param served_version_id [String] Serve this version of the Plugin (prefixed `pluginver_`) and pin the served…
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @raise [Anthropic::Models::CMEKKeyDisabledError]
        # @raise [Anthropic::Models::CMEKKeyNetworkBlockedError]
        # @raise [Anthropic::Models::Organization::ScanFailedError]
        # @raise [Anthropic::Models::SandboxEgressRestrictedError]
        # @raise [Anthropic::Models::Organization::ScanPendingError]
        # @raise [Anthropic::Models::SkillNameTakenError]
        #
        # @return [Anthropic::Models::Organization::Plugin]
        #
        # @see Anthropic::Models::Organization::PluginUpdateParams
        def update(plugin_id, params)
          parsed, options = Anthropic::Organization::PluginUpdateParams.dump_request(params, :plugin_id)
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_PLUGINS_UPDATE,
            span_attributes: {"anthropic.organization.plugin.id" => plugin_id},
            span_route: "/v1/organizations/plugins/{plugin_id}",
            method: :post,
            path: ["v1/organizations/plugins/%1$s", plugin_id],
            body: parsed,
            model: Anthropic::Organization::Plugin,
            options: options
          )
        end

        # List the Plugins created under the organization, newest first: those in the
        # organization's own plugin marketplaces and those in members' personal plugin
        # marketplaces.
        #
        # Plugins in members' personal marketplaces are listed with the same detail as the
        # organization's own, and their files can be downloaded through the version
        # archive endpoint. Those downloads can be recorded on the Compliance API activity
        # feed; the version archive endpoint says when.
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
        # {Anthropic::Models::Organization::PluginListParams} for more details.
        #
        # @overload list(created_at_gt: nil, created_at_gte: nil, created_at_lt: nil, created_at_lte: nil, limit: nil, marketplace_id: nil, organization_id: nil, owner_type: nil, owner_user_id: nil, page: nil, request_options: {})
        #
        # @param created_at_gt [Time, nil] RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
        #
        # @param created_at_gte [Time, nil] RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
        #
        # @param created_at_lt [Time, nil] RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
        #
        # @param created_at_lte [Time, nil] RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
        #
        # @param limit [Integer] Number of items to return per page.
        #
        # @param marketplace_id [String, nil] Only Plugins in this plugin marketplace (prefixed `marketplace_`).
        #
        # @param organization_id [String, nil] For a `read:org_audit` or `read:compliance_org_data` key created for all of a…
        #
        # @param owner_type [Symbol, Anthropic::Models::Organization::PluginOwnerType, nil] `organization` for Plugins in the organization's plugin marketplaces, `user`…
        #
        # @param owner_user_id [String, nil] Only Plugins in this member's personal plugin marketplaces (prefixed `user_`)…
        #
        # @param page [String, nil] Optionally set to the `next_page` token from the previous response.
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Organization::Plugin>]
        #
        # @see Anthropic::Models::Organization::PluginListParams
        def list(params = {})
          parsed, options = Anthropic::Organization::PluginListParams.dump_request(params)
          query = Anthropic::Internal::Util.encode_query_params(parsed)
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_PLUGINS_LIST,
            span_route: "/v1/organizations/plugins",
            span_query: %w[
              created_at[gt]
              created_at[gte]
              created_at[lt]
              created_at[lte]
              limit
              marketplace_id
              organization_id
              owner_type
              owner_user_id
              page
            ],
            method: :get,
            path: "v1/organizations/plugins",
            query: query.transform_keys(
              created_at_gt: "created_at[gt]",
              created_at_gte: "created_at[gte]",
              created_at_lt: "created_at[lt]",
              created_at_lte: "created_at[lte]"
            ),
            page: Anthropic::Internal::PageCursor,
            model: Anthropic::Organization::Plugin,
            options: options
          )
        end

        # Permanently delete a Plugin and every version it holds, exactly as when an
        # administrator deletes it in claude.ai. The Plugin may belong to the organization
        # or to a member, including a member who has since left the organization. Do not
        # delete a Plugin only because your pipeline did not create it: a member or an
        # administrator might have added it in claude.ai.
        #
        # An organization-owned Plugin's installation settings go with it; a member-owned
        # Plugin's shares are withdrawn and its owner no longer has it.
        #
        # To take an organization-owned Plugin out of use reversibly, set its
        # organization-wide installation setting to `not_available` instead (and remove or
        # change any group settings, which override it for their members). Only a Plugin
        # in a `manual` marketplace can be deleted here; one synchronized from a
        # repository is removed by removing it from the repository (400).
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
        # @overload delete(plugin_id, request_options: {})
        #
        # @param plugin_id [String] ID of the Plugin (prefixed `plugin_`).
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @raise [Anthropic::Models::CMEKKeyDisabledError]
        # @raise [Anthropic::Models::SandboxEgressRestrictedError]
        #
        # @return [Anthropic::Models::Organization::DeletedPlugin]
        #
        # @see Anthropic::Models::Organization::PluginDeleteParams
        def delete(plugin_id, params = {})
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_PLUGINS_DELETE,
            span_attributes: {"anthropic.organization.plugin.id" => plugin_id},
            span_route: "/v1/organizations/plugins/{plugin_id}",
            method: :delete,
            path: ["v1/organizations/plugins/%1$s", plugin_id],
            model: Anthropic::Organization::DeletedPlugin,
            options: params[:request_options]
          )
        end

        # @api private
        #
        # @param client [Anthropic::Client]
        def initialize(client:)
          @client = client
          @versions = Anthropic::Resources::Organization::Plugins::Versions.new(client: client)
          @installation_settings =
            Anthropic::Resources::Organization::Plugins::InstallationSettings.new(client: client)
          @shares = Anthropic::Resources::Organization::Plugins::Shares.new(client: client)
        end
      end
    end
  end
end
