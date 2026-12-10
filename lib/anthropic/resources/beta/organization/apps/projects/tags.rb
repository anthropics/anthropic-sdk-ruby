# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Organization
        class Apps
          class Projects
            class Tags
              # Retrieve a project's tags.
              #
              # Not every project can have tags. See
              # [Which projects can have tags](/docs/en/manage-claude/project-tags#which-projects-can-have-tags).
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
              # {Anthropic::Models::Beta::Organization::Apps::Projects::TagRetrieveParams} for
              # more details.
              #
              # @overload retrieve(claude_project_id, betas: nil, request_options: {})
              #
              # @param claude_project_id [String] ID of the project. Treat it as an opaque string. These endpoints don't list proj
              #
              # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `ce-project-tags-2026-10-09` in thi
              #
              # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @raise [Anthropic::Models::SandboxEgressRestrictedError]
              #
              # @return [Anthropic::Models::Beta::Organization::Apps::Projects::BetaProjectTags]
              #
              # @see Anthropic::Models::Beta::Organization::Apps::Projects::TagRetrieveParams
              def retrieve(claude_project_id, params = {})
                parsed, options =
                  Anthropic::Beta::Organization::Apps::Projects::TagRetrieveParams.dump_request(
                    params,
                    :claude_project_id
                  )
                @client.request(
                  qualifiers: {beta: "true"},
                  span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_APPS_PROJECTS_TAGS_RETRIEVE,
                  span_attributes: {"anthropic.organization.app.project.id" => claude_project_id},
                  span_route: "/v1/organizations/apps/projects/{claude_project_id}/tags",
                  method: :get,
                  path: ["v1/organizations/apps/projects/%1$s/tags", claude_project_id],
                  headers: parsed.transform_keys(betas: "anthropic-beta"),
                  model: Anthropic::Beta::Organization::Apps::Projects::BetaProjectTags,
                  options: {extra_headers: {"anthropic-beta" => "ce-project-tags-2026-10-09"}, **options}
                )
              end

              # Set or remove a project's tags, merging the changes into the tags it has. Values
              # for keys you don't name are kept.
              #
              # Not every project can have tags. See
              # [Which projects can have tags](/docs/en/manage-claude/project-tags#which-projects-can-have-tags).
              #
              # A tag set with an upgraded project's classic ID stays on the classic project and
              # doesn't reach the upgraded project.
              #
              # On the project that the request names, all of the changes apply, or none do. A
              # project can have values for at most 16 tag keys, archived keys included. The
              # limit applies to the result, so one request can remove a tag and add another.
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
              # {Anthropic::Models::Beta::Organization::Apps::Projects::TagUpdateParams} for
              # more details.
              #
              # @overload update(claude_project_id, tags:, betas: nil, request_options: {})
              #
              # @param claude_project_id [String] Path param: ID of the project. Treat it as an opaque string. These endpoints don
              #
              # @param tags [Hash{Symbol=>String, nil}] Body param: Changes to merge into the project's tags, at most 64 tag keys. Each
              #
              # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
              #
              # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @raise [Anthropic::Models::Beta::BetaInvalidTagValueError]
              # @raise [Anthropic::Models::Beta::Organization::Apps::BetaTagKeyArchivedError]
              # @raise [Anthropic::Models::Beta::Organization::Apps::BetaTagValueArchivedError]
              # @raise [Anthropic::Models::Beta::Organization::Apps::BetaTagValueNotOnListError]
              # @raise [Anthropic::Models::Beta::Organization::Apps::BetaTooManyUnlistedTagValuesError]
              # @raise [Anthropic::Models::Beta::Organization::Apps::BetaUnknownTagKeyError]
              # @raise [Anthropic::Models::SandboxEgressRestrictedError]
              #
              # @return [Anthropic::Models::Beta::Organization::Apps::Projects::BetaProjectTags]
              #
              # @see Anthropic::Models::Beta::Organization::Apps::Projects::TagUpdateParams
              def update(claude_project_id, params)
                parsed, options =
                  Anthropic::Beta::Organization::Apps::Projects::TagUpdateParams.dump_request(
                    params,
                    :claude_project_id
                  )
                header_params = {betas: "anthropic-beta"}
                @client.request(
                  qualifiers: {beta: "true"},
                  span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_APPS_PROJECTS_TAGS_UPDATE,
                  span_attributes: {"anthropic.organization.app.project.id" => claude_project_id},
                  span_route: "/v1/organizations/apps/projects/{claude_project_id}/tags",
                  method: :post,
                  path: ["v1/organizations/apps/projects/%1$s/tags", claude_project_id],
                  headers: parsed.slice(*header_params.keys).transform_keys(header_params),
                  body: parsed.except(*header_params.keys),
                  model: Anthropic::Beta::Organization::Apps::Projects::BetaProjectTags,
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
