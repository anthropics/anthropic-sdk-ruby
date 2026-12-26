# frozen_string_literal: true

module Anthropic
  module Resources
    class Organization
      class Plugins
        class Shares
          # List the shares the owner of a member-owned Plugin has given — to every member
          # of the organization, to an RBAC Group, or to one member — most recently granted
          # first.
          #
          # Shares are read-only in this API: members give and withdraw them in claude.ai.
          # The Plugin's `owner` gave each share listed. An organization-owned Plugin has
          # installation settings instead of shares, so this path returns 404 for one.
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
          # {Anthropic::Models::Organization::Plugins::ShareListParams} for more details.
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
          # @param target_type [Symbol, Anthropic::Models::Organization::Plugins::ShareListParams::TargetType, nil] Only shares with this kind of target: `organization` (every member)…
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Organization::Plugins::PluginShare>]
          #
          # @see Anthropic::Models::Organization::Plugins::ShareListParams
          def list(plugin_id, params = {})
            parsed, options =
              Anthropic::Organization::Plugins::ShareListParams.dump_request(params, :plugin_id)
            query = Anthropic::Internal::Util.encode_query_params(parsed)
            @client.request(
              span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_PLUGINS_SHARES_LIST,
              span_attributes: {"anthropic.organization.plugin.id" => plugin_id},
              span_route: "/v1/organizations/plugins/{plugin_id}/shares",
              span_query: %w[limit organization_id page target_type],
              method: :get,
              path: ["v1/organizations/plugins/%1$s/shares", plugin_id],
              query: query,
              page: Anthropic::Internal::PageCursor,
              model: Anthropic::Organization::Plugins::PluginShare,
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
