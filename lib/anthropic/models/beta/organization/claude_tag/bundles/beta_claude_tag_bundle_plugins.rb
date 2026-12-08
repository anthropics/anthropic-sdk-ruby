# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            # @see Anthropic::Resources::Beta::Organization::ClaudeTag::Bundles::Plugins#retrieve
            class BetaClaudeTagBundlePlugins < Anthropic::Internal::Type::BaseModel
              # @!attribute bundle_id
              #   The Bundle's identifier. Starts with `capp_`.
              #
              #   @return [String]
              required :bundle_id, String

              # @!attribute plugin_ids
              #   The Plugins' identifiers, in the order the Bundle holds them. Each starts with
              #   `plugin_`, except that an entry added in claude.ai can have another form. Empty
              #   when it holds none.
              #
              #   @return [Array<String>]
              required :plugin_ids, Anthropic::Internal::Type::ArrayOf[String]

              # @!attribute type
              #
              #   @return [Symbol, :bundle_plugins]
              required :type, const: :bundle_plugins

              # @!method initialize(bundle_id:, plugin_ids:, type: :bundle_plugins)
              #   The Plugins a Bundle holds, which load in the sessions that can use the Bundle.
              #
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundlePlugins}
              #   for more details.
              #
              #   @param bundle_id [String] The Bundle's identifier. Starts with `capp_`.
              #
              #   @param plugin_ids [Array<String>] The Plugins' identifiers, in the order the Bundle holds them. Each starts with
              #
              #   @param type [Symbol, :bundle_plugins]
            end
          end
        end
      end
    end
  end
end
