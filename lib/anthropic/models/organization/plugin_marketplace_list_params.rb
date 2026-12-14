# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      # @see Anthropic::Resources::Organization::PluginMarketplaces#list
      class PluginMarketplaceListParams < Anthropic::Internal::Type::BaseModel
        extend Anthropic::Internal::Type::RequestParameters::Converter
        include Anthropic::Internal::Type::RequestParameters

        # @!attribute limit
        #   Number of items to return per page.
        #
        #   Defaults to `20`. Ranges from `1` to `1000`.
        #
        #   @return [Integer, nil]
        optional :limit, Integer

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

        # @!attribute owner_type
        #   `organization` for the organization's plugin marketplaces, `user` for members'
        #   personal plugin marketplaces.
        #
        #   @return [Symbol, Anthropic::Models::Organization::PluginOwnerType, nil]
        optional :owner_type, enum: -> { Anthropic::Organization::PluginOwnerType }, nil?: true

        # @!attribute page
        #   Optionally set to the `next_page` token from the previous response.
        #
        #   @return [String, nil]
        optional :page, String, nil?: true

        # @!attribute source
        #   Only plugin marketplaces with this `source`: `manual` for those whose Plugins
        #   are uploaded; `github`, `gitlab` or `public_git` for those synchronized from a
        #   Git repository. `directory` (Anthropic's catalog) is never listed here.
        #
        #   @return [Symbol, Anthropic::Models::Organization::PluginMarketplaceSource, nil]
        optional :source, enum: -> { Anthropic::Organization::PluginMarketplaceSource }, nil?: true

        # @!method initialize(limit: nil, organization_id: nil, owner_type: nil, page: nil, source: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Organization::PluginMarketplaceListParams} for more details.
        #
        #   @param limit [Integer] Number of items to return per page.
        #
        #   @param organization_id [String, nil] For a `read:org_audit` or `read:compliance_org_data` key created for all of a…
        #
        #   @param owner_type [Symbol, Anthropic::Models::Organization::PluginOwnerType, nil] `organization` for the organization's plugin marketplaces, `user` for members'…
        #
        #   @param page [String, nil] Optionally set to the `next_page` token from the previous response.
        #
        #   @param source [Symbol, Anthropic::Models::Organization::PluginMarketplaceSource, nil] Only plugin marketplaces with this `source`: `manual` for those whose Plugins…
        #
        #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
