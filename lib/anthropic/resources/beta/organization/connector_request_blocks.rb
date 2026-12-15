# frozen_string_literal: true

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
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Organization::ConnectorRequestBlockRetrieveParams} for
          # more details.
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
          # @return [Anthropic::Models::Beta::Organization::BetaConnectorRequestBlock]
          #
          # @see Anthropic::Models::Beta::Organization::ConnectorRequestBlockRetrieveParams
          def retrieve(directory_connector_id, params = {})
            query_params = [:organization_id]
            parsed, options =
              Anthropic::Beta::Organization::ConnectorRequestBlockRetrieveParams.dump_request(
                params,
                :directory_connector_id
              )
            query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
            @client.request(
              qualifiers: {beta: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CONNECTOR_REQUEST_BLOCKS_RETRIEVE,
              span_attributes: {
                "anthropic.organization.connector_request_block.id" => directory_connector_id
              },
              span_route: "/v1/organizations/connector_request_blocks/{directory_connector_id}",
              span_query: %w[organization_id],
              method: :get,
              path: ["v1/organizations/connector_request_blocks/%1$s", directory_connector_id],
              query: query,
              headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
              model: Anthropic::Beta::Organization::BetaConnectorRequestBlock,
              options: {extra_headers: {"anthropic-beta" => "ce-connectors-2026-09-16"}, **options}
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
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Organization::ConnectorRequestBlockListParams} for
          # more details.
          #
          # @overload list(limit: nil, organization_id: nil, page: nil, betas: nil, request_options: {})
          #
          # @param limit [Integer] Query param: Page size; default 20, max 1000.
          #
          # @param organization_id [String, nil] Query param: For a `read:compliance_org_data` or `read:org_audit` key created…
          #
          # @param page [String, nil] Query param: Opaque cursor from a previous response's `next_page`.
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Beta::Organization::BetaConnectorRequestBlock>]
          #
          # @see Anthropic::Models::Beta::Organization::ConnectorRequestBlockListParams
          def list(params = {})
            query_params = [:limit, :organization_id, :page]
            parsed, options =
              Anthropic::Beta::Organization::ConnectorRequestBlockListParams.dump_request(params)
            query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
            @client.request(
              qualifiers: {beta: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CONNECTOR_REQUEST_BLOCKS_LIST,
              span_route: "/v1/organizations/connector_request_blocks",
              span_query: %w[limit organization_id page],
              method: :get,
              path: "v1/organizations/connector_request_blocks",
              query: query,
              headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
              page: Anthropic::Internal::PageCursor,
              model: Anthropic::Beta::Organization::BetaConnectorRequestBlock,
              options: {extra_headers: {"anthropic-beta" => "ce-connectors-2026-09-16"}, **options}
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
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Organization::ConnectorRequestBlockDeleteParams} for
          # more details.
          #
          # @overload delete(directory_connector_id, betas: nil, request_options: {})
          #
          # @param directory_connector_id [String] ID of the connector's listing in the connector directory (prefixed `mcpd_`)…
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `ce-connectors-2026-09-16` in this…
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @raise [Anthropic::Models::SandboxEgressRestrictedError]
          #
          # @return [Anthropic::Models::Beta::Organization::BetaDeletedConnectorRequestBlock]
          #
          # @see Anthropic::Models::Beta::Organization::ConnectorRequestBlockDeleteParams
          def delete(directory_connector_id, params = {})
            parsed, options =
              Anthropic::Beta::Organization::ConnectorRequestBlockDeleteParams.dump_request(
                params,
                :directory_connector_id
              )
            @client.request(
              qualifiers: {beta: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CONNECTOR_REQUEST_BLOCKS_DELETE,
              span_attributes: {
                "anthropic.organization.connector_request_block.id" => directory_connector_id
              },
              span_route: "/v1/organizations/connector_request_blocks/{directory_connector_id}",
              method: :delete,
              path: ["v1/organizations/connector_request_blocks/%1$s", directory_connector_id],
              headers: parsed.transform_keys(betas: "anthropic-beta"),
              model: Anthropic::Beta::Organization::BetaDeletedConnectorRequestBlock,
              options: {extra_headers: {"anthropic-beta" => "ce-connectors-2026-09-16"}, **options}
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
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Organization::ConnectorRequestBlockSetParams} for more
          # details.
          #
          # @overload set(directory_connector_id, betas: nil, request_options: {})
          #
          # @param directory_connector_id [String] ID of the connector's listing in the connector directory (prefixed `mcpd_`)…
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `ce-connectors-2026-09-16` in this…
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @raise [Anthropic::Models::SandboxEgressRestrictedError]
          # @raise [Anthropic::Models::Beta::Organization::BetaBlockNotRecordedError]
          #
          # @return [Anthropic::Models::Beta::Organization::BetaConnectorRequestBlock]
          #
          # @see Anthropic::Models::Beta::Organization::ConnectorRequestBlockSetParams
          def set(directory_connector_id, params = {})
            parsed, options =
              Anthropic::Beta::Organization::ConnectorRequestBlockSetParams.dump_request(
                params,
                :directory_connector_id
              )
            @client.request(
              qualifiers: {beta: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_CONNECTOR_REQUEST_BLOCKS_SET,
              span_attributes: {
                "anthropic.organization.connector_request_block.id" => directory_connector_id
              },
              span_route: "/v1/organizations/connector_request_blocks/{directory_connector_id}",
              method: :post,
              path: ["v1/organizations/connector_request_blocks/%1$s", directory_connector_id],
              headers: parsed.transform_keys(betas: "anthropic-beta"),
              model: Anthropic::Beta::Organization::BetaConnectorRequestBlock,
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
