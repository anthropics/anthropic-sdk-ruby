# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      # @see Anthropic::Resources::Organization::PluginMarketplaces#retrieve
      class PluginMarketplaceRetrieveParams < Anthropic::Internal::Type::BaseModel
        extend Anthropic::Internal::Type::RequestParameters::Converter
        include Anthropic::Internal::Type::RequestParameters

        # @!attribute marketplace_id
        #   ID of the plugin marketplace (prefixed `marketplace_`).
        #
        #   @return [String]
        required :marketplace_id, String

        # @!attribute organization_id
        #   For a `read:org_audit` or `read:compliance_org_data` key created for all of a
        #   parent organization's linked organizations: a child organization of that parent
        #   to read instead of the organization the key was created in, given as the
        #   organization's UUID or its `org_`-prefixed ID. A value that is neither returns a
        #   400; an organization that is not a child of the key's parent, or where the
        #   Plugins API is not available, returns a 404. Any other key may pass only its own
        #   organization's ID here; another organization returns a 404. A key with no
        #   organization of its own must always pass `organization_id`.
        #
        #   @return [String, nil]
        optional :organization_id, String, nil?: true

        # @!method initialize(marketplace_id:, organization_id: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Organization::PluginMarketplaceRetrieveParams} for more
        #   details.
        #
        #   @param marketplace_id [String] ID of the plugin marketplace (prefixed `marketplace_`).
        #
        #   @param organization_id [String, nil] For a `read:org_audit` or `read:compliance_org_data` key created for all of a…
        #
        #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
