# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ConnectorRequests
          # @see Anthropic::Resources::Beta::Organization::ConnectorRequests::Requesters#list
          class RequesterListParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            # @!attribute directory_connector_id
            #   ID of the connector's listing in the connector directory (prefixed `mcpd_`), the
            #   same ID as `directory_connector.id` on Connector Requests and Connector Request
            #   Blocks.
            #
            #   @return [String]
            required :directory_connector_id, String

            # @!attribute actor_ids
            #   Only these members' requests (user IDs, prefixed `user_`); at most 100.
            #
            #   @return [Array<String>, nil]
            optional :actor_ids, Anthropic::Internal::Type::ArrayOf[String], nil?: true

            # @!attribute limit
            #   Page size; default 20, max 100.
            #
            #   @return [Integer, nil]
            optional :limit, Integer

            # @!attribute organization_id
            #   For a `read:compliance_org_data` or `read:org_audit` key created for all of a
            #   parent organization's linked organizations: a child organization of that parent
            #   to read instead of the organization the key was created in, given as the
            #   organization's UUID or its `org_`-prefixed ID. A value that is neither returns a
            #   400; an organization that is not a child of the key's parent, or where the
            #   Connectors API is not available, returns a 404. Any other key may pass only its
            #   own organization's ID here; another organization returns a 404. A key with no
            #   organization of its own must always pass `organization_id`.
            #
            #   @return [String, nil]
            optional :organization_id, String, nil?: true

            # @!attribute page
            #   Opaque cursor from a previous response's `next_page`.
            #
            #   @return [String, nil]
            optional :page, String, nil?: true

            # @!attribute resolution_ids
            #   Only the requests these decisions answered (`resolution_id` values, prefixed
            #   `rsln_`); at most 100.
            #
            #   @return [Array<String>, nil]
            optional :resolution_ids, Anthropic::Internal::Type::ArrayOf[String], nil?: true

            # @!attribute status
            #   Only requests with these statuses. Omit for all.
            #
            #   @return [Array<Symbol, Anthropic::Models::Beta::Organization::BetaConnectorRequestStatus>, nil]
            optional :status,
                     -> {
                       Anthropic::Internal::Type::ArrayOf[
                         enum: Anthropic::Beta::Organization::BetaConnectorRequestStatus
                       ]
                     },
                     nil?: true

            # @!attribute betas
            #   This endpoint is in beta: requests must send `ce-connectors-2026-09-16` in this
            #   header.
            #
            #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
            optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

            # @!method initialize(directory_connector_id:, actor_ids: nil, limit: nil, organization_id: nil, page: nil, resolution_ids: nil, status: nil, betas: nil, request_options: {})
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Organization::ConnectorRequests::RequesterListParams}
            #   for more details.
            #
            #   @param directory_connector_id [String] ID of the connector's listing in the connector directory (prefixed `mcpd_`), the
            #
            #   @param actor_ids [Array<String>, nil] Only these members' requests (user IDs, prefixed `user_`); at most 100.
            #
            #   @param limit [Integer] Page size; default 20, max 100.
            #
            #   @param organization_id [String, nil] For a `read:compliance_org_data` or `read:org_audit` key created for all of a pa
            #
            #   @param page [String, nil] Opaque cursor from a previous response's `next_page`.
            #
            #   @param resolution_ids [Array<String>, nil] Only the requests these decisions answered (`resolution_id` values, prefixed
            #
            #   @param status [Array<Symbol, Anthropic::Models::Beta::Organization::BetaConnectorRequestStatus>, nil] Only requests with these statuses. Omit for all.
            #
            #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `ce-connectors-2026-09-16` in this
            #
            #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
          end
        end
      end
    end
  end
end
