# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      # @see Anthropic::Resources::Organization::PluginMarketplaces#update
      class PluginMarketplaceUpdateParams < Anthropic::Internal::Type::BaseModel
        extend Anthropic::Internal::Type::RequestParameters::Converter
        include Anthropic::Internal::Type::RequestParameters

        # @!attribute marketplace_id
        #   ID of the plugin marketplace (prefixed `marketplace_`).
        #
        #   @return [String]
        required :marketplace_id, String

        # @!attribute default_installation_preference
        #   The organization-wide installation setting every Plugin in the marketplace
        #   without one of its own gets: one of `required`, `auto_install`, `available`,
        #   `not_available`. Once set it can be changed but not removed.
        #
        #   @return [Symbol, Anthropic::Models::Organization::PluginInstallationPreference]
        required :default_installation_preference,
                 enum: -> { Anthropic::Organization::PluginInstallationPreference }

        # @!method initialize(marketplace_id:, default_installation_preference:, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Organization::PluginMarketplaceUpdateParams} for more
        #   details.
        #
        #   @param marketplace_id [String] ID of the plugin marketplace (prefixed `marketplace_`).
        #
        #   @param default_installation_preference [Symbol, Anthropic::Models::Organization::PluginInstallationPreference] The organization-wide installation setting every Plugin in the marketplace…
        #
        #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
