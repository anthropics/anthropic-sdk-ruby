# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Organization
        class Apps
          class ProjectTagKeys
            class Values
              # Add a value to a tag key's list. A value that's already on the list is returned
              # unchanged. If it's archived, it stays archived, so check `archived_at` in the
              # response.
              #
              # If the key's `allow_any_value` is `true`, the request returns a `400` with error
              # code `tag_key_not_list`. If the key is archived, it returns a `400` with error
              # code `tag_key_archived`.
              #
              # **Accepted credentials:** an organization-level Admin API key with the
              # `write:project_tags` scope.
              #
              # Every request must include the beta header
              # `anthropic-beta: ce-project-tags-2026-10-09`. The SDKs and the `ant` CLI send it
              # for you. A request without it, or from an organization that doesn't have access
              # to project tags, returns `404`. The Admin API for project tags is in beta for
              # eligible Claude Enterprise organizations. See
              # [Before you begin](/docs/en/manage-claude/project-tags#before-you-begin).
              #
              # A write that returns `503` may have applied. Retrying it is safe.
              #
              # Some parameter documentations has been truncated, see
              # {Anthropic::Models::Beta::Organization::Apps::ProjectTagKeys::ValueCreateParams}
              # for more details.
              #
              # @overload create(project_tag_key_id, value:, betas: nil, request_options: {})
              #
              # @param project_tag_key_id [String] Path param: ID of the tag key (prefixed `tkey_`).
              #
              # @param value [String] Body param: The value to add, 1 to 256 characters. A value that's already on the
              #
              # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
              #
              # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @raise [Anthropic::Models::Beta::BetaInvalidTagValueError]
              # @raise [Anthropic::Models::Beta::Organization::Apps::BetaTagKeyArchivedError]
              # @raise [Anthropic::Models::Beta::Organization::Apps::BetaTagKeyNotListError]
              # @raise [Anthropic::Models::Beta::Organization::Apps::BetaTooManyListedTagValuesError]
              # @raise [Anthropic::Models::SandboxEgressRestrictedError]
              #
              # @return [Anthropic::Models::Beta::Organization::Apps::ProjectTagKeys::BetaProjectTagValue]
              #
              # @see Anthropic::Models::Beta::Organization::Apps::ProjectTagKeys::ValueCreateParams
              def create(project_tag_key_id, params)
                parsed, options =
                  Anthropic::Beta::Organization::Apps::ProjectTagKeys::ValueCreateParams.dump_request(
                    params,
                    :project_tag_key_id
                  )
                header_params = {betas: "anthropic-beta"}
                @client.request(
                  qualifiers: {beta: "true"},
                  span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_APPS_PROJECT_TAG_KEYS_VALUES_CREATE,
                  span_attributes: {"anthropic.organization.app.project_tag_key.id" => project_tag_key_id},
                  span_route: "/v1/organizations/apps/project_tag_keys/{project_tag_key_id}/values",
                  method: :post,
                  path: ["v1/organizations/apps/project_tag_keys/%1$s/values", project_tag_key_id],
                  headers: parsed.slice(*header_params.keys).transform_keys(header_params),
                  body: parsed.except(*header_params.keys),
                  model: Anthropic::Beta::Organization::Apps::ProjectTagKeys::BetaProjectTagValue,
                  options: {extra_headers: {"anthropic-beta" => "ce-project-tags-2026-10-09"}, **options}
                )
              end

              # List the values on a tag key's list, ordered by their lower-case form.
              #
              # If the key's `allow_any_value` is `true`, the request returns a `400` with error
              # code `tag_key_not_list`, even if the key still has a list from before it was
              # switched to allow any value.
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
              # {Anthropic::Models::Beta::Organization::Apps::ProjectTagKeys::ValueListParams}
              # for more details.
              #
              # @overload list(project_tag_key_id, include_archived: nil, limit: nil, page: nil, prefix: nil, betas: nil, request_options: {})
              #
              # @param project_tag_key_id [String] Path param: ID of the tag key (prefixed `tkey_`).
              #
              # @param include_archived [Boolean] Query param: Whether to include archived values. Defaults to `false`.
              #
              # @param limit [Integer] Query param: Number of items to return per page.
              #
              # @param page [String, nil] Query param: Cursor from the previous response's `next_page`. Send it with the s
              #
              # @param prefix [String, nil] Query param: Only return values that begin with this text, ignoring letter case.
              #
              # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
              #
              # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @raise [Anthropic::Models::Beta::Organization::Apps::BetaTagKeyNotListError]
              # @raise [Anthropic::Models::SandboxEgressRestrictedError]
              #
              # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Beta::Organization::Apps::ProjectTagKeys::BetaProjectTagValue>]
              #
              # @see Anthropic::Models::Beta::Organization::Apps::ProjectTagKeys::ValueListParams
              def list(project_tag_key_id, params = {})
                query_params = [:include_archived, :limit, :page, :prefix]
                parsed, options =
                  Anthropic::Beta::Organization::Apps::ProjectTagKeys::ValueListParams.dump_request(
                    params,
                    :project_tag_key_id
                  )
                query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
                @client.request(
                  qualifiers: {beta: "true"},
                  span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_APPS_PROJECT_TAG_KEYS_VALUES_LIST,
                  span_attributes: {"anthropic.organization.app.project_tag_key.id" => project_tag_key_id},
                  span_route: "/v1/organizations/apps/project_tag_keys/{project_tag_key_id}/values",
                  span_query: %w[include_archived limit page prefix],
                  method: :get,
                  path: ["v1/organizations/apps/project_tag_keys/%1$s/values", project_tag_key_id],
                  query: query,
                  headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
                  page: Anthropic::Internal::PageCursor,
                  model: Anthropic::Beta::Organization::Apps::ProjectTagKeys::BetaProjectTagValue,
                  options: {extra_headers: {"anthropic-beta" => "ce-project-tags-2026-10-09"}, **options}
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
  end
end
