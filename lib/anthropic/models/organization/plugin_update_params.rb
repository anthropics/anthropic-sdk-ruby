# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      # @see Anthropic::Resources::Organization::Plugins#update
      class PluginUpdateParams < Anthropic::Internal::Type::BaseModel
        extend Anthropic::Internal::Type::RequestParameters::Converter
        include Anthropic::Internal::Type::RequestParameters

        # @!attribute plugin_id
        #   ID of the Plugin (prefixed `plugin_`).
        #
        #   @return [String]
        required :plugin_id, String

        # @!attribute served_version_id
        #   Serve this version of the Plugin (prefixed `pluginver_`) and pin the served
        #   version to it; `latest` is not accepted.
        #
        #   @return [String]
        required :served_version_id, String

        # @!method initialize(plugin_id:, served_version_id:, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Organization::PluginUpdateParams} for more details.
        #
        #   @param plugin_id [String] ID of the Plugin (prefixed `plugin_`).
        #
        #   @param served_version_id [String] Serve this version of the Plugin (prefixed `pluginver_`) and pin the served…
        #
        #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
