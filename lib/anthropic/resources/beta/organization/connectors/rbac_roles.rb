# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Organization
        class Connectors
          class RBACRoles
            # List what each of the organization's RBAC Roles grants for one Connector.
            #
            # There is one entry per RBAC Role the organization has, whether or not the role
            # grants the connector, in the order the List RBAC Roles endpoint returns the
            # roles. RBAC Roles limit only members whose organization role is `managed`. Such
            # a member may use the connector when any RBAC Role they hold grants it, and the
            # Connector's `enabled` switch and `tool_policies` still apply. An organization
            # with no RBAC Roles gets an empty list. Read a role's `display_name` with the Get
            # RBAC Role endpoint, which needs its own scopes.
            #
            # An entry's `permission` is `unknown` when this endpoint did not determine that
            # role's access, because the role holds more permissions than this endpoint reads
            # or was no longer found when its permissions were read. Do not read `unknown` as
            # `blocked`. Read the page again, and if the value persists, list that role's
            # permissions with the List RBAC Role Permissions endpoint, which needs one of its
            # own scopes, such as `read:org_audit`.
            #
            # **Accepted credentials:** an Admin API key with the `read:connectors` or
            # `read:org_audit` scope, or a Compliance Access Key with the
            # `read:compliance_org_data` scope. That scope is accepted only while the
            # Compliance API is enabled.
            #
            # Every request must include the beta header
            # `anthropic-beta: ce-connectors-2026-09-16`. A request without it returns `404`,
            # exactly as if the endpoint did not exist. The Connectors API is in beta and is
            # available to Claude Enterprise organizations only. It is not available to Claude
            # Platform (Claude Console) organizations, or to organizations with HIPAA
            # readiness enabled.
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Organization::Connectors::RBACRoleListParams} for more
            # details.
            #
            # @overload list(connector_id, limit: nil, organization_id: nil, page: nil, betas: nil, request_options: {})
            #
            # @param connector_id [String] Path param: ID of the Connector (prefixed `mcpsrv_`).
            #
            # @param limit [Integer] Query param: Page size; default 20, max 100.
            #
            # @param organization_id [String, nil] Query param: For a `read:compliance_org_data` or `read:org_audit` key created…
            #
            # @param page [String, nil] Query param: Opaque cursor from a previous response's `next_page`.
            #
            # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
            #
            # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Beta::Organization::Connectors::BetaConnectorRBACRole>]
            #
            # @see Anthropic::Models::Beta::Organization::Connectors::RBACRoleListParams
            def list(connector_id, params = {})
              query_params = [:limit, :organization_id, :page]
              parsed, options =
                Anthropic::Beta::Organization::Connectors::RBACRoleListParams.dump_request(
                  params,
                  :connector_id
                )
              query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
              @client.request(
                qualifiers: {beta: "true"},
                span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CONNECTORS_RBAC_ROLES_LIST,
                span_attributes: {"anthropic.organization.connector.id" => connector_id},
                span_route: "/v1/organizations/connectors/{connector_id}/rbac_roles",
                span_query: %w[limit organization_id page],
                method: :get,
                path: ["v1/organizations/connectors/%1$s/rbac_roles", connector_id],
                query: query,
                headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
                page: Anthropic::Internal::PageCursor,
                model: Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole,
                options: {extra_headers: {"anthropic-beta" => "ce-connectors-2026-09-16"}, **options}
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
