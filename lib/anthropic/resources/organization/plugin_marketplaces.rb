# frozen_string_literal: true

module Anthropic
  module Resources
    class Organization
      class PluginMarketplaces
        # Retrieve a plugin marketplace by ID.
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
        # {Anthropic::Models::Organization::PluginMarketplaceRetrieveParams} for more
        # details.
        #
        # @overload retrieve(marketplace_id, organization_id: nil, request_options: {})
        #
        # @param marketplace_id [String] ID of the plugin marketplace (prefixed `marketplace_`).
        #
        # @param organization_id [String, nil] For a `read:org_audit` or `read:compliance_org_data` key created for all of a…
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Models::Organization::PluginMarketplace]
        #
        # @see Anthropic::Models::Organization::PluginMarketplaceRetrieveParams
        def retrieve(marketplace_id, params = {})
          parsed, options =
            Anthropic::Organization::PluginMarketplaceRetrieveParams.dump_request(params, :marketplace_id)
          query = Anthropic::Internal::Util.encode_query_params(parsed)
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_PLUGIN_MARKETPLACES_RETRIEVE,
            span_attributes: {"anthropic.organization.plugin_marketplace.id" => marketplace_id},
            span_route: "/v1/organizations/plugin_marketplaces/{marketplace_id}",
            span_query: %w[organization_id],
            method: :get,
            path: ["v1/organizations/plugin_marketplaces/%1$s", marketplace_id],
            query: query,
            model: Anthropic::Organization::PluginMarketplace,
            options: options
          )
        end

        # Set the default installation setting of one of the organization's own plugin
        # marketplaces. Every Plugin in it without a setting of its own gets this default
        # as its organization-wide setting, including Plugins added later.
        #
        # Pass it as `default_installation_preference`. A member's personal marketplace
        # cannot be updated here (403).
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
        # {Anthropic::Models::Organization::PluginMarketplaceUpdateParams} for more
        # details.
        #
        # @overload update(marketplace_id, default_installation_preference:, request_options: {})
        #
        # @param marketplace_id [String] ID of the plugin marketplace (prefixed `marketplace_`).
        #
        # @param default_installation_preference [Symbol, Anthropic::Models::Organization::PluginInstallationPreference] The organization-wide installation setting every Plugin in the marketplace…
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @raise [Anthropic::Models::SandboxEgressRestrictedError]
        #
        # @return [Anthropic::Models::Organization::PluginMarketplace]
        #
        # @see Anthropic::Models::Organization::PluginMarketplaceUpdateParams
        def update(marketplace_id, params)
          parsed, options =
            Anthropic::Organization::PluginMarketplaceUpdateParams.dump_request(params, :marketplace_id)
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_PLUGIN_MARKETPLACES_UPDATE,
            span_attributes: {"anthropic.organization.plugin_marketplace.id" => marketplace_id},
            span_route: "/v1/organizations/plugin_marketplaces/{marketplace_id}",
            method: :post,
            path: ["v1/organizations/plugin_marketplaces/%1$s", marketplace_id],
            body: parsed,
            model: Anthropic::Organization::PluginMarketplace,
            options: options
          )
        end

        # List the plugin marketplaces Plugins live in, newest first: the organization's
        # own and its members' personal ones.
        #
        # Plugin marketplaces are created, connected to a repository and deleted in
        # claude.ai, not through this API. The organization's library marketplace, the
        # organization-owned `manual` marketplace that uploads go to when no marketplace
        # is named, is created the first time something is put in it and is listed from
        # then on.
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
        # {Anthropic::Models::Organization::PluginMarketplaceListParams} for more details.
        #
        # @overload list(limit: nil, organization_id: nil, owner_type: nil, page: nil, source: nil, request_options: {})
        #
        # @param limit [Integer] Number of items to return per page.
        #
        # @param organization_id [String, nil] For a `read:org_audit` or `read:compliance_org_data` key created for all of a…
        #
        # @param owner_type [Symbol, Anthropic::Models::Organization::PluginOwnerType, nil] `organization` for the organization's plugin marketplaces, `user` for members'…
        #
        # @param page [String, nil] Optionally set to the `next_page` token from the previous response.
        #
        # @param source [Symbol, Anthropic::Models::Organization::PluginMarketplaceSource, nil] Only plugin marketplaces with this `source`: `manual` for those whose Plugins…
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Organization::PluginMarketplace>]
        #
        # @see Anthropic::Models::Organization::PluginMarketplaceListParams
        def list(params = {})
          parsed, options = Anthropic::Organization::PluginMarketplaceListParams.dump_request(params)
          query = Anthropic::Internal::Util.encode_query_params(parsed)
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_PLUGIN_MARKETPLACES_LIST,
            span_route: "/v1/organizations/plugin_marketplaces",
            span_query: %w[limit organization_id owner_type page source],
            method: :get,
            path: "v1/organizations/plugin_marketplaces",
            query: query,
            page: Anthropic::Internal::PageCursor,
            model: Anthropic::Organization::PluginMarketplace,
            options: options
          )
        end

        # Check whether a plugin marketplace, uploaded as a `.zip` of the marketplace
        # directory, would synchronize into claude.ai, without connecting or storing it.
        #
        # To check a public GitHub repository instead, use Validate Plugin Marketplace
        # Repository.
        #
        # The report says whether `marketplace.json` is well-formed, which plugins a
        # synchronization would skip and why, and which plugins have warnings. An archive
        # that cannot be read as a marketplace is reported, not refused: the response is a
        # report with `valid: false`. Plugin sources outside the marketplace are fetched
        # anonymously from GitHub, so a private one is reported as not found or as needing
        # a GitHub sign-in; a source on any other host is not fetched here, and the report
        # notes that it will be checked when the marketplace actually synchronizes.
        #
        # Nothing is recorded on the Compliance API activity feed.
        #
        # For a worked example, see
        # [Validate marketplace content](/docs/en/manage-claude/plugins-api#validate-marketplace-content)
        # in the Plugins API guide.
        #
        # **Accepted credentials:** an Admin API key with the `read:plugins` or
        # `write:plugins` scope; `read:org_audit` and `read:compliance_org_data` do not
        # grant it.
        #
        # **Rate limit:** 10 requests per minute per organization, shared by both
        # validation endpoints. Each request also counts toward the 300 per minute that
        # Plugins API `GET` requests share.
        #
        # The `anthropic-beta: ce-plugins-2026-09-01` header is accepted but not required.
        # A request without it must send `anthropic-version`. The Plugins API is available
        # to Claude Enterprise organizations only. It is not available to Claude Platform
        # (Claude Console) organizations, or to organizations with HIPAA readiness
        # enabled.
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Organization::PluginMarketplaceValidateArchiveParams} for
        # more details.
        #
        # @overload validate_archive(archive:, request_options: {})
        #
        # @param archive [Pathname, StringIO, IO, String, Anthropic::FilePart] A .zip of the marketplace directory (its contents at the root, or wrapped in…
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @raise [Anthropic::Models::UnsupportedCharsetError]
        # @raise [Anthropic::Models::SandboxEgressRestrictedError]
        #
        # @return [Anthropic::Models::Organization::PluginMarketplaceValidationReport]
        #
        # @see Anthropic::Models::Organization::PluginMarketplaceValidateArchiveParams
        def validate_archive(params)
          parsed, options =
            Anthropic::Organization::PluginMarketplaceValidateArchiveParams.dump_request(params)
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_PLUGIN_MARKETPLACES_VALIDATE_ARCHIVE,
            span_route: "/v1/organizations/plugin_marketplaces/validate_archive",
            method: :post,
            path: "v1/organizations/plugin_marketplaces/validate_archive",
            headers: {"content-type" => "multipart/form-data"},
            body: parsed,
            model: Anthropic::Organization::PluginMarketplaceValidationReport,
            options: options
          )
        end

        # Check whether a plugin marketplace held in a public GitHub repository would
        # synchronize into claude.ai, without connecting or storing it.
        #
        # To check a `.zip` of the marketplace directory instead, use Validate Plugin
        # Marketplace Archive.
        #
        # The report says whether `marketplace.json` is well-formed, which plugins a
        # synchronization would skip and why, and which plugins have warnings. A
        # repository that is missing, private, or has no such branch or commit is
        # reported, not refused: the response is a report with `valid: false`. Plugin
        # sources outside the marketplace are fetched anonymously from GitHub, so a
        # private one is reported as not found or as needing a GitHub sign-in; a source on
        # any other host is not fetched here, and the report notes that it will be checked
        # when the marketplace actually synchronizes.
        #
        # Nothing is recorded on the Compliance API activity feed.
        #
        # For a worked example, see
        # [Validate marketplace content](/docs/en/manage-claude/plugins-api#validate-marketplace-content)
        # in the Plugins API guide.
        #
        # **Accepted credentials:** an Admin API key with the `read:plugins` or
        # `write:plugins` scope; `read:org_audit` and `read:compliance_org_data` do not
        # grant it.
        #
        # **Rate limit:** 10 requests per minute per organization, shared by both
        # validation endpoints. Each request also counts toward the 300 per minute that
        # Plugins API `GET` requests share.
        #
        # The `anthropic-beta: ce-plugins-2026-09-01` header is accepted but not required.
        # A request without it must send `anthropic-version`. The Plugins API is available
        # to Claude Enterprise organizations only. It is not available to Claude Platform
        # (Claude Console) organizations, or to organizations with HIPAA readiness
        # enabled.
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Organization::PluginMarketplaceValidateRepositoryParams} for
        # more details.
        #
        # @overload validate_repository(repository_url:, ref: nil, request_options: {})
        #
        # @param repository_url [String] The `https://` URL of a public repository on github.com that holds the…
        #
        # @param ref [String, nil] The branch to validate the tip of, or the full 40-character SHA of the commit…
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @raise [Anthropic::Models::SandboxEgressRestrictedError]
        #
        # @return [Anthropic::Models::Organization::PluginMarketplaceValidationReport]
        #
        # @see Anthropic::Models::Organization::PluginMarketplaceValidateRepositoryParams
        def validate_repository(params)
          parsed, options =
            Anthropic::Organization::PluginMarketplaceValidateRepositoryParams.dump_request(params)
          @client.request(
            span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_PLUGIN_MARKETPLACES_VALIDATE_REPOSITORY,
            span_route: "/v1/organizations/plugin_marketplaces/validate_repository",
            method: :post,
            path: "v1/organizations/plugin_marketplaces/validate_repository",
            body: parsed,
            model: Anthropic::Organization::PluginMarketplaceValidationReport,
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
