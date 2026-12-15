# typed: strong

module Anthropic
  module Resources
    class Beta
      class Organization
        class Connectors
          sig do
            returns(
              Anthropic::Resources::Beta::Organization::Connectors::RBACRoles
            )
          end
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
          sig do
            params(
              connector_id: String,
              organization_id: T.nilable(String),
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(Anthropic::Beta::Organization::BetaConnector)
          end
          def retrieve(
            # Path param: ID of the Connector (prefixed `mcpsrv_`).
            connector_id,
            # Query param: For a `read:compliance_org_data` or `read:org_audit` key created
            # for all of a parent organization's linked organizations: a child organization of
            # that parent to read instead of the organization the key was created in, given as
            # the organization's UUID or its `org_`-prefixed ID. A value that is neither
            # returns a 400; an organization that is not a child of the key's parent, or where
            # the Connectors API is not available, returns a 404. Any other key may pass only
            # its own organization's ID here; another organization returns a 404. A key with
            # no organization of its own must always pass `organization_id`.
            organization_id: nil,
            # Header param: This endpoint is in beta: requests must send
            # `ce-connectors-2026-09-16` in this header.
            betas: nil,
            request_options: {}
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
          sig do
            params(
              created_at_gt: T.nilable(Time),
              created_at_gte: T.nilable(Time),
              created_at_lt: T.nilable(Time),
              created_at_lte: T.nilable(Time),
              directory_connector_ids: T.nilable(T::Array[String]),
              enabled: T.nilable(T::Boolean),
              installation_source:
                T.nilable(
                  Anthropic::Beta::Organization::ConnectorListParams::InstallationSource::OrSymbol
                ),
              limit: Integer,
              organization_id: T.nilable(String),
              page: T.nilable(String),
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(
              Anthropic::Internal::PageCursor[
                Anthropic::Beta::Organization::BetaConnector
              ]
            )
          end
          def list(
            # Query param: RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
            created_at_gt: nil,
            # Query param: RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
            created_at_gte: nil,
            # Query param: RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
            created_at_lt: nil,
            # Query param: RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
            created_at_lte: nil,
            # Query param: Only connectors added from these directory listings (prefixed
            # `mcpd_`); at most 100.
            directory_connector_ids: nil,
            # Query param: Only connectors whose `enabled` switch has this value.
            enabled: nil,
            # Query param: Only connectors added this way: `directory` or `custom`.
            installation_source: nil,
            # Query param: Page size; default 20, max 100.
            limit: nil,
            # Query param: For a `read:compliance_org_data` or `read:org_audit` key created
            # for all of a parent organization's linked organizations: a child organization of
            # that parent to read instead of the organization the key was created in, given as
            # the organization's UUID or its `org_`-prefixed ID. A value that is neither
            # returns a 400; an organization that is not a child of the key's parent, or where
            # the Connectors API is not available, returns a 404. Any other key may pass only
            # its own organization's ID here; another organization returns a 404. A key with
            # no organization of its own must always pass `organization_id`.
            organization_id: nil,
            # Query param: Opaque cursor from a previous response's `next_page`.
            page: nil,
            # Header param: This endpoint is in beta: requests must send
            # `ce-connectors-2026-09-16` in this header.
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
