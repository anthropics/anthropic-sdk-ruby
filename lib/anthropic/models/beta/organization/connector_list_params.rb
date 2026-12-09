# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # @see Anthropic::Resources::Beta::Organization::Connectors#list
        class ConnectorListParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          # @!attribute created_at_gt
          #   RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
          #
          #   @return [Time, nil]
          optional :created_at_gt, Time, nil?: true

          # @!attribute created_at_gte
          #   RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
          #
          #   @return [Time, nil]
          optional :created_at_gte, Time, nil?: true

          # @!attribute created_at_lt
          #   RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
          #
          #   @return [Time, nil]
          optional :created_at_lt, Time, nil?: true

          # @!attribute created_at_lte
          #   RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
          #
          #   @return [Time, nil]
          optional :created_at_lte, Time, nil?: true

          # @!attribute directory_connector_ids
          #   Only connectors added from these directory listings (prefixed `mcpd_`); at
          #   most 100.
          #
          #   @return [Array<String>, nil]
          optional :directory_connector_ids, Anthropic::Internal::Type::ArrayOf[String], nil?: true

          # @!attribute enabled
          #   Only connectors whose `enabled` switch has this value.
          #
          #   @return [Boolean, nil]
          optional :enabled, Anthropic::Internal::Type::Boolean, nil?: true

          # @!attribute installation_source
          #   Only connectors added this way: `directory` or `custom`.
          #
          #   @return [Symbol, Anthropic::Models::Beta::Organization::ConnectorListParams::InstallationSource, nil]
          optional :installation_source,
                   enum: -> { Anthropic::Beta::Organization::ConnectorListParams::InstallationSource },
                   nil?: true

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

          # @!method initialize(created_at_gt: nil, created_at_gte: nil, created_at_lt: nil, created_at_lte: nil, directory_connector_ids: nil, enabled: nil, installation_source: nil, limit: nil, organization_id: nil, page: nil, betas: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::ConnectorListParams} for more details.
          #
          #   @param created_at_gt [Time, nil] RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
          #
          #   @param created_at_gte [Time, nil] RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
          #
          #   @param created_at_lt [Time, nil] RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
          #
          #   @param created_at_lte [Time, nil] RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
          #
          #   @param directory_connector_ids [Array<String>, nil] Only connectors added from these directory listings (prefixed `mcpd_`); at most
          #
          #   @param enabled [Boolean, nil] Only connectors whose `enabled` switch has this value.
          #
          #   @param installation_source [Symbol, Anthropic::Models::Beta::Organization::ConnectorListParams::InstallationSource, nil] Only connectors added this way: `directory` or `custom`.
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

          # Only connectors added this way: `directory` or `custom`.
          module InstallationSource
            extend Anthropic::Internal::Type::Enum

            CUSTOM = :custom
            DIRECTORY = :directory

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
