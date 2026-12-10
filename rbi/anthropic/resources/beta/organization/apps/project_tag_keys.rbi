# typed: strong

module Anthropic
  module Resources
    class Beta
      class Organization
        class Apps
          class ProjectTagKeys
            sig do
              returns(
                Anthropic::Resources::Beta::Organization::Apps::ProjectTagKeys::Values
              )
            end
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
            sig do
              params(
                project_tag_key_id: String,
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(Anthropic::Beta::Organization::Apps::BetaProjectTagKey)
            end
            def retrieve(
              # ID of the tag key (prefixed `tkey_`).
              project_tag_key_id,
              # This endpoint is in beta: requests must send `ce-project-tags-2026-10-09` in
              # this header.
              betas: nil,
              request_options: {}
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
            sig do
              params(
                include_archived: T::Boolean,
                limit: Integer,
                page: T.nilable(String),
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(
                Anthropic::Internal::PageCursor[
                  Anthropic::Beta::Organization::Apps::BetaProjectTagKey
                ]
              )
            end
            def list(
              # Query param: Whether to include archived tag keys. Defaults to `false`.
              include_archived: nil,
              # Query param: Number of items to return per page.
              #
              # Defaults to `20`. Ranges from `1` to `1000`.
              limit: nil,
              # Query param: Cursor from the previous response's `next_page`. Send it with the
              # same `include_archived` as that request. Otherwise, the request returns `400`.
              page: nil,
              # Header param: This endpoint is in beta: requests must send
              # `ce-project-tags-2026-10-09` in this header.
              betas: nil,
              request_options: {}
            )
            end

            # @api private
            sig { params(client: Anthropic::Client).returns(T.attached_class) }
            def self.new(client:)
            end
          end
        end
      end
    end
  end
end
