# typed: strong

module Anthropic
  module Resources
    class Beta
      class Organization
        class ConnectorRequests
          class Requesters
            # List the members who asked for one directory connector, one entry per request,
            # newest first.
            #
            # A member who asked again after a decision has one entry per request, and only
            # current members' requests are listed. The entries that one decision answered
            # share its `resolution_id`, so filter by `resolution_ids[]` to list the members
            # one decision answered. Returns `404` when no current member of the organization
            # has asked for the connector.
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
                directory_connector_id: String,
                actor_ids: T.nilable(T::Array[String]),
                limit: Integer,
                organization_id: T.nilable(String),
                page: T.nilable(String),
                resolution_ids: T.nilable(T::Array[String]),
                status:
                  T.nilable(
                    T::Array[
                      Anthropic::Beta::Organization::BetaConnectorRequestStatus::OrSymbol
                    ]
                  ),
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(
                Anthropic::Internal::PageCursor[
                  Anthropic::Beta::Organization::ConnectorRequests::BetaConnectorRequestRequester
                ]
              )
            end
            def list(
              # Path param: ID of the connector's listing in the connector directory (prefixed
              # `mcpd_`), the same ID as `directory_connector.id` on Connector Requests and
              # Connector Request Blocks.
              directory_connector_id,
              # Query param: Only these members' requests (user IDs, prefixed `user_`); at
              # most 100.
              actor_ids: nil,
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
              # Query param: Only the requests these decisions answered (`resolution_id` values,
              # prefixed `rsln_`); at most 100.
              resolution_ids: nil,
              # Query param: Only requests with these statuses. Omit for all.
              status: nil,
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
