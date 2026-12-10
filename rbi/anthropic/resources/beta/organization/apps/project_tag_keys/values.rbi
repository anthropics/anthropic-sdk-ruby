# typed: strong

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
              sig do
                params(
                  project_tag_key_id: String,
                  value: String,
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions::OrHash
                ).returns(
                  Anthropic::Beta::Organization::Apps::ProjectTagKeys::BetaProjectTagValue
                )
              end
              def create(
                # Path param: ID of the tag key (prefixed `tkey_`).
                project_tag_key_id,
                # Body param: The value to add, 1 to 256 characters. A value that's already on the
                # list, compared exactly and case-sensitively, is returned unchanged. If it's
                # archived, it stays archived, so check `archived_at` in the response.
                value:,
                # Header param: This endpoint is in beta: requests must send
                # `ce-project-tags-2026-10-09` in this header.
                betas: nil,
                request_options: {}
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
              sig do
                params(
                  project_tag_key_id: String,
                  include_archived: T::Boolean,
                  limit: Integer,
                  page: T.nilable(String),
                  prefix: T.nilable(String),
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions::OrHash
                ).returns(
                  Anthropic::Internal::PageCursor[
                    Anthropic::Beta::Organization::Apps::ProjectTagKeys::BetaProjectTagValue
                  ]
                )
              end
              def list(
                # Path param: ID of the tag key (prefixed `tkey_`).
                project_tag_key_id,
                # Query param: Whether to include archived values. Defaults to `false`.
                include_archived: nil,
                # Query param: Number of items to return per page.
                #
                # Defaults to `20`. Ranges from `1` to `100`.
                limit: nil,
                # Query param: Cursor from the previous response's `next_page`. Send it with the
                # same `include_archived` and `prefix` as that request. Otherwise, the request
                # returns `400`.
                page: nil,
                # Query param: Only return values that begin with this text, ignoring letter case.
                # Must be 1 to 256 characters.
                prefix: nil,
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
