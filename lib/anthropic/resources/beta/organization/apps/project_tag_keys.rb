# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Organization
        class Apps
          class ProjectTagKeys
            # @return [Anthropic::Resources::Beta::Organization::Apps::ProjectTagKeys::Values]
            attr_reader :values

            # Retrieve a tag key, archived or not.
            #
            # **Accepted credentials:** an organization-level Admin API key with the
            # `read:project_tags` scope.
            #
            # Every request must include the beta header
            # `anthropic-beta: ce-project-tags-2026-10-09`. The SDKs and the `ant` CLI send it
            # for you. A request without it, or from an organization that doesn't have access
            # to project tags, returns `404`. The Admin API for project tags is in beta for
            # eligible Claude Enterprise organizations. See
            # [Before you begin](/docs/en/manage-claude/project-tags#before-you-begin).
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Organization::Apps::ProjectTagKeyRetrieveParams} for
            # more details.
            #
            # @overload retrieve(project_tag_key_id, betas: nil, request_options: {})
            #
            # @param project_tag_key_id [String] ID of the tag key (prefixed `tkey_`).
            #
            # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `ce-project-tags-2026-10-09` in thi
            #
            # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @raise [Anthropic::Models::SandboxEgressRestrictedError]
            #
            # @return [Anthropic::Models::Beta::Organization::Apps::BetaProjectTagKey]
            #
            # @see Anthropic::Models::Beta::Organization::Apps::ProjectTagKeyRetrieveParams
            def retrieve(project_tag_key_id, params = {})
              parsed, options =
                Anthropic::Beta::Organization::Apps::ProjectTagKeyRetrieveParams.dump_request(
                  params,
                  :project_tag_key_id
                )
              @client.request(
                qualifiers: {beta: "true"},
                span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_APPS_PROJECT_TAG_KEYS_RETRIEVE,
                span_attributes: {"anthropic.organization.app.project_tag_key.id" => project_tag_key_id},
                span_route: "/v1/organizations/apps/project_tag_keys/{project_tag_key_id}",
                method: :get,
                path: ["v1/organizations/apps/project_tag_keys/%1$s", project_tag_key_id],
                headers: parsed.transform_keys(betas: "anthropic-beta"),
                model: Anthropic::Beta::Organization::Apps::BetaProjectTagKey,
                options: {extra_headers: {"anthropic-beta" => "ce-project-tags-2026-10-09"}, **options}
              )
            end

            # List the organization's tag keys, newest first.
            #
            # **Accepted credentials:** an organization-level Admin API key with the
            # `read:project_tags` scope.
            #
            # Every request must include the beta header
            # `anthropic-beta: ce-project-tags-2026-10-09`. The SDKs and the `ant` CLI send it
            # for you. A request without it, or from an organization that doesn't have access
            # to project tags, returns `404`. The Admin API for project tags is in beta for
            # eligible Claude Enterprise organizations. See
            # [Before you begin](/docs/en/manage-claude/project-tags#before-you-begin).
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Organization::Apps::ProjectTagKeyListParams} for more
            # details.
            #
            # @overload list(include_archived: nil, limit: nil, page: nil, betas: nil, request_options: {})
            #
            # @param include_archived [Boolean] Query param: Whether to include archived tag keys. Defaults to `false`.
            #
            # @param limit [Integer] Query param: Number of items to return per page.
            #
            # @param page [String, nil] Query param: Cursor from the previous response's `next_page`. Send it with the s
            #
            # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
            #
            # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @raise [Anthropic::Models::SandboxEgressRestrictedError]
            #
            # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Beta::Organization::Apps::BetaProjectTagKey>]
            #
            # @see Anthropic::Models::Beta::Organization::Apps::ProjectTagKeyListParams
            def list(params = {})
              query_params = [:include_archived, :limit, :page]
              parsed, options =
                Anthropic::Beta::Organization::Apps::ProjectTagKeyListParams.dump_request(params)
              query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
              @client.request(
                qualifiers: {beta: "true"},
                span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_APPS_PROJECT_TAG_KEYS_LIST,
                span_route: "/v1/organizations/apps/project_tag_keys",
                span_query: %w[include_archived limit page],
                method: :get,
                path: "v1/organizations/apps/project_tag_keys",
                query: query,
                headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
                page: Anthropic::Internal::PageCursor,
                model: Anthropic::Beta::Organization::Apps::BetaProjectTagKey,
                options: {extra_headers: {"anthropic-beta" => "ce-project-tags-2026-10-09"}, **options}
              )
            end

            # @api private
            #
            # @param client [Anthropic::Client]
            def initialize(client:)
              @client = client
              @values =
                Anthropic::Resources::Beta::Organization::Apps::ProjectTagKeys::Values.new(client: client)
            end
          end
        end
      end
    end
  end
end
