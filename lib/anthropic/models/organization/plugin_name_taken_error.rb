# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      # The marketplace already holds this name. `plugin_id` is the Plugin that holds
      # it, and can be absent.
      class PluginNameTakenError < Anthropic::Errors::ConflictError
        # @!method error_code
        #   @return [Symbol, :plugin_name_taken]

        # @return [Anthropic::Models::Organization::PluginNameTakenErrorDetails]
        def details
          Anthropic::Internal::Type::Converter.coerce(
            Anthropic::Organization::PluginNameTakenErrorDetails,
            Anthropic::Internal::Util.dig(body, [:error, :details])
          )
        end
      end
    end
  end
end
