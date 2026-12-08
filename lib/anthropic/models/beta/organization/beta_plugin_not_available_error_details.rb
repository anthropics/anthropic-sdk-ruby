# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaPluginNotAvailableErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :plugin_not_available]
          required :error_code, const: :plugin_not_available

          # @!attribute plugin_ids
          #   Each identifier of the request that names no Plugin available to the
          #   organization, in the order sent.
          #
          #   @return [Array<String>]
          required :plugin_ids, Anthropic::Internal::Type::ArrayOf[String]

          # @!method initialize(plugin_ids:, error_code: :plugin_not_available)
          #   The update adds a Plugin that is not available to the organization.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::BetaPluginNotAvailableErrorDetails} for
          #   more details.
          #
          #   @param plugin_ids [Array<String>] Each identifier of the request that names no Plugin available to the organizatio
          #
          #   @param error_code [Symbol, :plugin_not_available]
        end
      end
    end
  end
end
