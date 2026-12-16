# typed: strong

module Anthropic
  module Resources
    class Beta
      class Organization
        class ConnectorRequestBlocks
          # Retrieve the organization's Connector Request Block for one directory connector.
          #
          # Returns `404` when the connector is not blocked.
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
              organization_id: T.nilable(String),
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(Anthropic::Beta::Organization::BetaConnectorRequestBlock)
          end
          def retrieve(
            # Path param: ID of the connector's listing in the connector directory (prefixed
            # `mcpd_`), the same ID as `directory_connector.id` on Connector Requests and
            # Connector Request Blocks.
            directory_connector_id,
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

          # List the organization's Connector Request Blocks, the most recently set first.
          #
          # A Connector Request Block stops the organization's members from asking for one
          # directory connector in claude.ai. It is identified by `directory_connector.id`
          # and has no ID of its own. A block is set with the Set Connector Request Block
          # endpoint, by denying a Connector Request with `block`, or by an owner who
          # declines the connector with a block in claude.ai, and it does not expire. It is
          # removed with the Delete Connector Request Block endpoint, by approving the
          # connector's Connector Request, or when an owner enables the connector in
          # claude.ai. A block can exist for a connector that nobody asked for, and is
          # independent of a Connector Request's `status`.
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
              limit: Integer,
              organization_id: T.nilable(String),
              page: T.nilable(String),
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(
              Anthropic::Internal::PageCursor[
                Anthropic::Beta::Organization::BetaConnectorRequestBlock
              ]
            )
          end
          def list(
            # Query param: Page size; default 20, max 1000.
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

          # Remove the organization's Connector Request Block for one directory connector,
          # so that members can ask for the connector again.
          #
          # Nothing else changes: members waiting on the connector keep waiting, and the
          # connector is not enabled. Returns `404` when the connector is not blocked,
          # including when its block was already removed.
          #
          # **Accepted credentials:** an Admin API key with the `write:connector_requests`
          # scope.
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
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(
              Anthropic::Beta::Organization::BetaDeletedConnectorRequestBlock
            )
          end
          def delete(
            # ID of the connector's listing in the connector directory (prefixed `mcpd_`), the
            # same ID as `directory_connector.id` on Connector Requests and Connector Request
            # Blocks.
            directory_connector_id,
            # This endpoint is in beta: requests must send `ce-connectors-2026-09-16` in this
            # header.
            betas: nil,
            request_options: {}
          )
          end

          # Block one directory connector for the organization, whether or not any member
          # asked for it.
          #
          # Members can no longer ask for the connector, and every member waiting on it is
          # denied, as the Deny Connector Request endpoint does. The block is set whatever
          # the Connector Request's `status`. A block that is already present is left as it
          # is and returned. Only a connector that the connector directory lists and shows
          # to the organization can be blocked with this endpoint, and any other returns
          # `404`. To block one that it no longer shows, deny its Connector Request with
          # `block`. A block on a connector that the organization has enabled takes effect
          # once the connector is removed.
          #
          # Setting a block is done in steps that each take effect on their own. A `503`
          # means the call may have stopped part of the way: members it denied stay denied,
          # no block was recorded, and repeating the call finishes it. A `503` with error
          # code `block_not_recorded` means that every waiting member was denied but the
          # block was not recorded. Repeat the call to finish. If the directory has stopped
          # showing the connector meanwhile, the repeat returns `404`, and denying its
          # Connector Request with `block` sets the block instead.
          #
          # **Accepted credentials:** an Admin API key with the `write:connector_requests`
          # scope.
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
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(Anthropic::Beta::Organization::BetaConnectorRequestBlock)
          end
          def set(
            # ID of the connector's listing in the connector directory (prefixed `mcpd_`), the
            # same ID as `directory_connector.id` on Connector Requests and Connector Request
            # Blocks.
            directory_connector_id,
            # This endpoint is in beta: requests must send `ce-connectors-2026-09-16` in this
            # header.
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
