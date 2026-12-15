# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Organization
        class ConnectorRequests
          # @return [Anthropic::Resources::Beta::Organization::ConnectorRequests::Requesters]
          attr_reader :requesters

          # Retrieve the organization's Connector Request for one directory connector.
          #
          # Returns `404` when no current member of the organization has asked for the
          # connector.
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
          # {Anthropic::Models::Beta::Organization::ConnectorRequestRetrieveParams} for more
          # details.
          #
          # @overload retrieve(directory_connector_id, organization_id: nil, betas: nil, request_options: {})
          #
          # @param directory_connector_id [String] Path param: ID of the connector's listing in the connector directory (prefixed…
          #
          # @param organization_id [String, nil] Query param: For a `read:compliance_org_data` or `read:org_audit` key created…
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @raise [Anthropic::Models::Beta::Organization::BetaTooManyConnectorRequestsError]
          #
          # @return [Anthropic::Models::Beta::Organization::BetaConnectorRequest]
          #
          # @see Anthropic::Models::Beta::Organization::ConnectorRequestRetrieveParams
          def retrieve(directory_connector_id, params = {})
            query_params = [:organization_id]
            parsed, options =
              Anthropic::Beta::Organization::ConnectorRequestRetrieveParams.dump_request(
                params,
                :directory_connector_id
              )
            query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
            @client.request(
              qualifiers: {beta: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CONNECTOR_REQUESTS_RETRIEVE,
              span_attributes: {"anthropic.organization.connector_request.id" => directory_connector_id},
              span_route: "/v1/organizations/connector_requests/{directory_connector_id}",
              span_query: %w[organization_id],
              method: :get,
              path: ["v1/organizations/connector_requests/%1$s", directory_connector_id],
              query: query,
              headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
              model: Anthropic::Beta::Organization::BetaConnectorRequest,
              options: {extra_headers: {"anthropic-beta" => "ce-connectors-2026-09-16"}, **options}
            )
          end

          # List the organization's Connector Requests, the most recently requested first.
          #
          # A Connector Request gathers the requests that the organization's members make,
          # in claude.ai's connector directory, for one connector. There is one per
          # directory connector that a current member has asked for, identified by
          # `directory_connector.id`, with no ID of its own. Its `status` is `pending` while
          # any member is waiting for a decision, and otherwise reports the most recent
          # decision, made through this API or by an owner in claude.ai. When a member asks
          # again after a decision, the same Connector Request returns to `pending`. Only
          # current members' requests count: when a member leaves, their requests stop
          # counting, and a Connector Request with no requester left is no longer returned.
          #
          # Filters combine, and apply again on every page, so a Connector Request decided
          # while you page through `status[]=pending` drops out of later pages, and one
          # asked for again while you page can appear twice or be skipped. A recent decision
          # or block change, made through this API or in claude.ai, may not show in reads
          # right away.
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
          # {Anthropic::Models::Beta::Organization::ConnectorRequestListParams} for more
          # details.
          #
          # @overload list(actor_ids: nil, directory_connector_ids: nil, limit: nil, organization_id: nil, page: nil, status: nil, betas: nil, request_options: {})
          #
          # @param actor_ids [Array<String>, nil] Query param: Only the Connector Requests these members asked for (user IDs…
          #
          # @param directory_connector_ids [Array<String>, nil] Query param: Only the Connector Requests for these directory connectors…
          #
          # @param limit [Integer] Query param: Page size; default 20, max 100.
          #
          # @param organization_id [String, nil] Query param: For a `read:compliance_org_data` or `read:org_audit` key created…
          #
          # @param page [String, nil] Query param: Opaque cursor from a previous response's `next_page`.
          #
          # @param status [Array<Symbol, Anthropic::Models::Beta::Organization::BetaConnectorRequestStatus>, nil] Query param: Only Connector Requests with these statuses. Omit for all.
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @raise [Anthropic::Models::Beta::Organization::BetaTooManyConnectorRequestsError]
          #
          # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Beta::Organization::BetaConnectorRequest>]
          #
          # @see Anthropic::Models::Beta::Organization::ConnectorRequestListParams
          def list(params = {})
            query_params = [:actor_ids, :directory_connector_ids, :limit, :organization_id, :page, :status]
            parsed, options = Anthropic::Beta::Organization::ConnectorRequestListParams.dump_request(params)
            query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
            @client.request(
              qualifiers: {beta: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CONNECTOR_REQUESTS_LIST,
              span_route: "/v1/organizations/connector_requests",
              span_query: %w[actor_ids directory_connector_ids limit organization_id page status],
              method: :get,
              path: "v1/organizations/connector_requests",
              query: query,
              headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
              page: Anthropic::Internal::PageCursor,
              model: Anthropic::Beta::Organization::BetaConnectorRequest,
              options: {extra_headers: {"anthropic-beta" => "ce-connectors-2026-09-16"}, **options}
            )
          end

          # Approve the organization's Connector Request for one directory connector: enable
          # the connector for the organization and approve every member waiting on it.
          #
          # The connector is enabled exactly as when an owner enables it in claude.ai with
          # no options: under the listing's name and URL, without managed sign-in, and with
          # no RBAC Role assignment, so members whose role grants all connectors can use it
          # at once. Every waiting member is approved, with this key as `resolved_by` and
          # one new `resolution_id`, any Connector Request Block on the connector is
          # removed, and the returned Connector Request's `connector_id` is the enabled
          # Connector's ID. If the organization already has a Connector for the listing,
          # nothing is created and the members are approved against it.
          #
          # The call is accepted while the Connector Request is `pending` or `approved`.
          # While it is `approved` and the organization still has the Connector, the call
          # enables nothing and only removes any block. While it is `denied`, the call
          # returns a `400` with error code `connector_request_denied`, because enabling a
          # connector with nobody waiting would leave the status `denied`. Enable the
          # connector in claude.ai's settings instead, or remove any Connector Request Block
          # and approve after a member asks again.
          #
          # Some connectors cannot be enabled through this API while the organization has no
          # Connector for the listing, and return a `400`: one that needs input at enable
          # time that only claude.ai's settings can take (`connector_requires_setup`, whose
          # `details.setup` says which input), one the organization enabled earlier and has
          # since removed (`connector_previously_removed`), any connector while the
          # organization must accept legal terms each time it enables one
          # (`legal_attestation_required`), and one that cannot be enabled in claude.ai
          # either (`connector_unavailable`). In the first three cases an owner can enable
          # the connector in claude.ai, which approves this request; in the last, deny the
          # request so that the members waiting on it are answered. Approvals that enable a
          # connector are also rate limited for each organization, beyond the Admin API's
          # request limits, and a `429` means nothing changed.
          #
          # Approving is done in steps that each take effect on their own. A `503` means the
          # call may have stopped part of the way: a Connector it enabled stays enabled,
          # members it approved stay approved, and repeating the call finishes it. A `503`
          # with error code `block_not_removed` means that everything but removing the block
          # was done. Repeat the call, or delete the Connector Request Block, to finish.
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
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Organization::ConnectorRequestApproveParams} for more
          # details.
          #
          # @overload approve(directory_connector_id, betas: nil, request_options: {})
          #
          # @param directory_connector_id [String] ID of the connector's listing in the connector directory (prefixed `mcpd_`)…
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `ce-connectors-2026-09-16` in this…
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @raise [Anthropic::Models::CMEKKeyDisabledError]
          # @raise [Anthropic::Models::Beta::Organization::BetaConnectorPreviouslyRemovedError]
          # @raise [Anthropic::Models::Beta::Organization::BetaConnectorRequestDeniedError]
          # @raise [Anthropic::Models::Beta::Organization::BetaConnectorRequiresSetupError]
          # @raise [Anthropic::Models::Beta::Organization::BetaConnectorUnavailableError]
          # @raise [Anthropic::Models::Beta::BetaLegalAttestationRequiredError]
          # @raise [Anthropic::Models::Beta::Organization::BetaTooManyConnectorRequestsError]
          # @raise [Anthropic::Models::SandboxEgressRestrictedError]
          # @raise [Anthropic::Models::Beta::Organization::BetaBlockNotRemovedError]
          #
          # @return [Anthropic::Models::Beta::Organization::BetaConnectorRequest]
          #
          # @see Anthropic::Models::Beta::Organization::ConnectorRequestApproveParams
          def approve(directory_connector_id, params = {})
            parsed, options =
              Anthropic::Beta::Organization::ConnectorRequestApproveParams.dump_request(
                params,
                :directory_connector_id
              )
            @client.request(
              qualifiers: {beta: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CONNECTOR_REQUESTS_APPROVE,
              span_attributes: {"anthropic.organization.connector_request.id" => directory_connector_id},
              span_route: "/v1/organizations/connector_requests/{directory_connector_id}/approve",
              method: :post,
              path: ["v1/organizations/connector_requests/%1$s/approve", directory_connector_id],
              headers: parsed.transform_keys(betas: "anthropic-beta"),
              model: Anthropic::Beta::Organization::BetaConnectorRequest,
              options: {extra_headers: {"anthropic-beta" => "ce-connectors-2026-09-16"}, **options}
            )
          end

          # Deny the organization's Connector Request for one directory connector: every
          # member waiting on it is denied, and with `block` the connector is also blocked,
          # so that members can no longer ask for it.
          #
          # The denial uses this key as `resolved_by` and one new `resolution_id`. Members
          # are not emailed, and claude.ai shows them the outcome. The call is also accepted
          # as a retry while the Connector Request is `denied`, and then sets the block if
          # `block` is true and no block is set yet. While the Connector Request is
          # `approved`, the call returns a `400` with error code
          # `connector_request_approved`. Set a Connector Request Block instead if members
          # should not be able to ask for the connector again.
          #
          # Denying is done in steps that each take effect on their own. A `503` means the
          # call may have stopped part of the way: members it denied stay denied, and
          # repeating the call finishes it. A `503` with error code `block_not_recorded`
          # means that the members were denied but the block was not recorded. Repeat the
          # call to finish.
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
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Organization::ConnectorRequestDenyParams} for more
          # details.
          #
          # @overload deny(directory_connector_id, block: nil, betas: nil, request_options: {})
          #
          # @param directory_connector_id [String] Path param: ID of the connector's listing in the connector directory (prefixed…
          #
          # @param block [Boolean] Body param: Also set a Connector Request Block on the connector, so that…
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @raise [Anthropic::Models::Beta::Organization::BetaConnectorRequestApprovedError]
          # @raise [Anthropic::Models::Beta::Organization::BetaTooManyConnectorRequestsError]
          # @raise [Anthropic::Models::SandboxEgressRestrictedError]
          # @raise [Anthropic::Models::Beta::Organization::BetaBlockNotRecordedError]
          #
          # @return [Anthropic::Models::Beta::Organization::BetaConnectorRequest]
          #
          # @see Anthropic::Models::Beta::Organization::ConnectorRequestDenyParams
          def deny(directory_connector_id, params = {})
            parsed, options =
              Anthropic::Beta::Organization::ConnectorRequestDenyParams.dump_request(
                params,
                :directory_connector_id
              )
            header_params = {betas: "anthropic-beta"}
            @client.request(
              qualifiers: {beta: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CONNECTOR_REQUESTS_DENY,
              span_attributes: {"anthropic.organization.connector_request.id" => directory_connector_id},
              span_route: "/v1/organizations/connector_requests/{directory_connector_id}/deny",
              method: :post,
              path: ["v1/organizations/connector_requests/%1$s/deny", directory_connector_id],
              headers: parsed.slice(*header_params.keys).transform_keys(header_params),
              body: parsed.except(*header_params.keys),
              model: Anthropic::Beta::Organization::BetaConnectorRequest,
              options: {extra_headers: {"anthropic-beta" => "ce-connectors-2026-09-16"}, **options}
            )
          end

          # @api private
          #
          # @param client [Anthropic::Client]
          def initialize(client:)
            @client = client
            @requesters =
              Anthropic::Resources::Beta::Organization::ConnectorRequests::Requesters.new(client: client)
          end
        end
      end
    end
  end
end
