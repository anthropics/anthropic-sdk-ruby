# typed: strong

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
            sig do
              params(
                connector_id: String,
                limit: Integer,
                organization_id: T.nilable(String),
                page: T.nilable(String),
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(
                Anthropic::Internal::PageCursor[
                  Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole
                ]
              )
            end
            def list(
              # Path param: ID of the Connector (prefixed `mcpsrv_`).
              connector_id,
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
end
