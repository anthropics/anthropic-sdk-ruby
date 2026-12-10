# typed: strong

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
              sig do
                params(
                  claude_project_id: String,
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions::OrHash
                ).returns(
                  Anthropic::Beta::Organization::Apps::Projects::BetaProjectTags
                )
              end
              def retrieve(
                # ID of the project. Treat it as an opaque string. These endpoints don't list
                # projects. To get the ID, see
                # [Find a project's ID](/docs/en/manage-claude/project-tags#find-a-projects-id).
                claude_project_id,
                # This endpoint is in beta: requests must send `ce-project-tags-2026-10-09` in
                # this header.
                betas: nil,
                request_options: {}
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
              sig do
                params(
                  claude_project_id: String,
                  tags: T::Hash[Symbol, T.nilable(String)],
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions::OrHash
                ).returns(
                  Anthropic::Beta::Organization::Apps::Projects::BetaProjectTags
                )
              end
              def update(
                # Path param: ID of the project. Treat it as an opaque string. These endpoints
                # don't list projects. To get the ID, see
                # [Find a project's ID](/docs/en/manage-claude/project-tags#find-a-projects-id).
                claude_project_id,
                # Body param: Changes to merge into the project's tags, at most 64 tag keys. Each
                # name must match a tag key's `key` exactly, including letter case. A string of 1
                # to 256 characters sets or replaces the tag key's value, and `null` removes it.
                # Tag keys that you don't name keep their values, and `{}` changes nothing.
                tags:,
                # Header param: This endpoint is in beta: requests must send
                # `ce-project-tags-2026-10-09` in this header.
                betas: nil,
                request_options: {}
              )
              end

              # @api private
              sig do
                params(client: Anthropic::Client).returns(T.attached_class)
              end
              def self.new(client:)
              end
            end
          end
        end
      end
    end
  end
end
