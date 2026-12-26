# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      # @see Anthropic::Resources::Organization::Plugins#delete
      class PluginDeleteParams < Anthropic::Internal::Type::BaseModel
        extend Anthropic::Internal::Type::RequestParameters::Converter
        include Anthropic::Internal::Type::RequestParameters

        # @!attribute plugin_id
        #   ID of the Plugin (prefixed `plugin_`).
        #
        #   @return [String]
        required :plugin_id, String

        # @!method initialize(plugin_id:, request_options: {})
        #   @param plugin_id [String] ID of the Plugin (prefixed `plugin_`).
        #
        #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
