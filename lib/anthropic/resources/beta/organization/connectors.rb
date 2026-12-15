# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Organization
        class Connectors
          # @return [Anthropic::Resources::Beta::Organization::Connectors::RBACRoles]
          attr_reader :rbac_roles

          # Retrieve one of the organization's Connectors by ID.
          #
          # A connector the organization has removed returns `404`.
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
          # {Anthropic::Models::Beta::Organization::ConnectorRetrieveParams} for more
          # details.
          #
          # @overload retrieve(connector_id, organization_id: nil, betas: nil, request_options: {})
          #
          # @param connector_id [String] Path param: ID of the Connector (prefixed `mcpsrv_`).
          #
          # @param organization_id [String, nil] Query param: For a `read:compliance_org_data` or `read:org_audit` key created…
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Models::Beta::Organization::BetaConnector]
          #
          # @see Anthropic::Models::Beta::Organization::ConnectorRetrieveParams
          def retrieve(connector_id, params = {})
            query_params = [:organization_id]
            parsed, options =
              Anthropic::Beta::Organization::ConnectorRetrieveParams.dump_request(params, :connector_id)
            query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
            @client.request(
              qualifiers: {beta: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CONNECTORS_RETRIEVE,
              span_attributes: {"anthropic.organization.connector.id" => connector_id},
              span_route: "/v1/organizations/connectors/{connector_id}",
              span_query: %w[organization_id],
              method: :get,
              path: ["v1/organizations/connectors/%1$s", connector_id],
              query: query,
              headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
              model: Anthropic::Beta::Organization::BetaConnector,
              options: {extra_headers: {"anthropic-beta" => "ce-connectors-2026-09-16"}, **options}
            )
          end

          # List the organization's Connectors, the most recently added first.
          #
          # A Connector is a remote MCP server the organization has added for its members:
          # from the connector directory in claude.ai, as a custom connector by URL, by
          # approving a Connector Request, or added by Anthropic (see `created_by`). A
          # removed connector is not listed. `enabled` is the owner's on/off switch, and
          # `tool_policies` are the most the owner lets members allow for each tool, with
          # `*` as the connector-wide default. What each RBAC Role grants for a connector is
          # on the List Connector RBAC Roles endpoint.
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
          # {Anthropic::Models::Beta::Organization::ConnectorListParams} for more details.
          #
          # @overload list(created_at_gt: nil, created_at_gte: nil, created_at_lt: nil, created_at_lte: nil, directory_connector_ids: nil, enabled: nil, installation_source: nil, limit: nil, organization_id: nil, page: nil, betas: nil, request_options: {})
          #
          # @param created_at_gt [Time, nil] Query param: RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
          #
          # @param created_at_gte [Time, nil] Query param: RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
          #
          # @param created_at_lt [Time, nil] Query param: RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
          #
          # @param created_at_lte [Time, nil] Query param: RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
          #
          # @param directory_connector_ids [Array<String>, nil] Query param: Only connectors added from these directory listings (prefixed…
          #
          # @param enabled [Boolean, nil] Query param: Only connectors whose `enabled` switch has this value.
          #
          # @param installation_source [Symbol, Anthropic::Models::Beta::Organization::ConnectorListParams::InstallationSource, nil] Query param: Only connectors added this way: `directory` or `custom`.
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
          # @raise [Anthropic::Models::Beta::Organization::BetaTooManyConnectorsError]
          #
          # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Beta::Organization::BetaConnector>]
          #
          # @see Anthropic::Models::Beta::Organization::ConnectorListParams
          def list(params = {})
            query_params =
              [
                :created_at_gt,
                :created_at_gte,
                :created_at_lt,
                :created_at_lte,
                :directory_connector_ids,
                :enabled,
                :installation_source,
                :limit,
                :organization_id,
                :page
              ]
            parsed, options = Anthropic::Beta::Organization::ConnectorListParams.dump_request(params)
            query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
            @client.request(
              qualifiers: {beta: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CONNECTORS_LIST,
              span_route: "/v1/organizations/connectors",
              span_query: %w[
                created_at[gt]
                created_at[gte]
                created_at[lt]
                created_at[lte]
                directory_connector_ids
                enabled
                installation_source
                limit
                organization_id
                page
              ],
              method: :get,
              path: "v1/organizations/connectors",
              query: query.transform_keys(
                created_at_gt: "created_at[gt]",
                created_at_gte: "created_at[gte]",
                created_at_lt: "created_at[lt]",
                created_at_lte: "created_at[lte]"
              ),
              headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
              page: Anthropic::Internal::PageCursor,
              model: Anthropic::Beta::Organization::BetaConnector,
              options: {extra_headers: {"anthropic-beta" => "ce-connectors-2026-09-16"}, **options}
            )
          end

          # @api private
          #
          # @param client [Anthropic::Client]
          def initialize(client:)
            @client = client
            @rbac_roles = Anthropic::Resources::Beta::Organization::Connectors::RBACRoles.new(client: client)
          end
        end
      end
    end
  end
end
