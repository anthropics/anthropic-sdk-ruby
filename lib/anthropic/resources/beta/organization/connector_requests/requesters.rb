# frozen_string_literal: true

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
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Organization::ConnectorRequests::RequesterListParams}
            # for more details.
            #
            # @overload list(directory_connector_id, actor_ids: nil, limit: nil, organization_id: nil, page: nil, resolution_ids: nil, status: nil, betas: nil, request_options: {})
            #
            # @param directory_connector_id [String] Path param: ID of the connector's listing in the connector directory (prefixed…
            #
            # @param actor_ids [Array<String>, nil] Query param: Only these members' requests (user IDs, prefixed `user_`); at most…
            #
            # @param limit [Integer] Query param: Page size; default 20, max 100.
            #
            # @param organization_id [String, nil] Query param: For a `read:compliance_org_data` or `read:org_audit` key created…
            #
            # @param page [String, nil] Query param: Opaque cursor from a previous response's `next_page`.
            #
            # @param resolution_ids [Array<String>, nil] Query param: Only the requests these decisions answered (`resolution_id`…
            #
            # @param status [Array<Symbol, Anthropic::Models::Beta::Organization::BetaConnectorRequestStatus>, nil] Query param: Only requests with these statuses. Omit for all.
            #
            # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
            #
            # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @raise [Anthropic::Models::Beta::Organization::BetaTooManyConnectorRequestsError]
            #
            # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Beta::Organization::ConnectorRequests::BetaConnectorRequestRequester>]
            #
            # @see Anthropic::Models::Beta::Organization::ConnectorRequests::RequesterListParams
            def list(directory_connector_id, params = {})
              query_params = [:actor_ids, :limit, :organization_id, :page, :resolution_ids, :status]
              parsed, options =
                Anthropic::Beta::Organization::ConnectorRequests::RequesterListParams.dump_request(
                  params,
                  :directory_connector_id
                )
              query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
              @client.request(
                qualifiers: {beta: "true"},
                span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CONNECTOR_REQUESTS_REQUESTERS_LIST,
                span_attributes: {"anthropic.organization.connector_request.id" => directory_connector_id},
                span_route: "/v1/organizations/connector_requests/{directory_connector_id}/requesters",
                span_query: %w[actor_ids limit organization_id page resolution_ids status],
                method: :get,
                path: ["v1/organizations/connector_requests/%1$s/requesters", directory_connector_id],
                query: query,
                headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
                page: Anthropic::Internal::PageCursor,
                model: Anthropic::Beta::Organization::ConnectorRequests::BetaConnectorRequestRequester,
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
