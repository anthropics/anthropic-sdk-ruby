# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Connectors
          # @see Anthropic::Resources::Beta::Organization::Connectors::RBACRoles#list
          class RBACRoleListParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            # @!attribute connector_id
            #   ID of the Connector (prefixed `mcpsrv_`).
            #
            #   @return [String]
            required :connector_id, String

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

            # @!attribute betas
            #   This endpoint is in beta: requests must send `ce-connectors-2026-09-16` in this
            #   header.
            #
            #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
            optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

            # @!method initialize(connector_id:, limit: nil, organization_id: nil, page: nil, betas: nil, request_options: {})
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Organization::Connectors::RBACRoleListParams} for more
            #   details.
            #
            #   @param connector_id [String] ID of the Connector (prefixed `mcpsrv_`).
            #
            #   @param limit [Integer] Page size; default 20, max 100.
            #
            #   @param organization_id [String, nil] For a `read:compliance_org_data` or `read:org_audit` key created for all of a pa
            #
            #   @param page [String, nil] Opaque cursor from a previous response's `next_page`.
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
