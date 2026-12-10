# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # @see Anthropic::Resources::Beta::Organization::ConnectorRequests#list
        class ConnectorRequestListParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          # @!attribute actor_ids
          #   Only the Connector Requests these members asked for (user IDs, prefixed
          #   `user_`); at most 100.
          #
          #   @return [Array<String>, nil]
          optional :actor_ids, Anthropic::Internal::Type::ArrayOf[String], nil?: true

          # @!attribute directory_connector_ids
          #   Only the Connector Requests for these directory connectors (prefixed `mcpd_`);
          #   at most 100.
          #
          #   @return [Array<String>, nil]
          optional :directory_connector_ids, Anthropic::Internal::Type::ArrayOf[String], nil?: true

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

          # @!attribute status
          #   Only Connector Requests with these statuses. Omit for all.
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

          # @!method initialize(actor_ids: nil, directory_connector_ids: nil, limit: nil, organization_id: nil, page: nil, status: nil, betas: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::ConnectorRequestListParams} for more
          #   details.
          #
          #   @param actor_ids [Array<String>, nil] Only the Connector Requests these members asked for (user IDs, prefixed `user_`)
          #
          #   @param directory_connector_ids [Array<String>, nil] Only the Connector Requests for these directory connectors (prefixed `mcpd_`); a
          #
          #   @param limit [Integer] Page size; default 20, max 100.
          #
          #   @param organization_id [String, nil] For a `read:compliance_org_data` or `read:org_audit` key created for all of a pa
          #
          #   @param page [String, nil] Opaque cursor from a previous response's `next_page`.
          #
          #   @param status [Array<Symbol, Anthropic::Models::Beta::Organization::BetaConnectorRequestStatus>, nil] Only Connector Requests with these statuses. Omit for all.
          #
          #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `ce-connectors-2026-09-16` in this
          #
          #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
