# typed: strong

module Anthropic
  module Models
    module Organization
      # The marketplace already holds this name. `plugin_id` is the Plugin that holds
      # it, and can be absent.
      class PluginNameTakenError < Anthropic::Errors::ConflictError
        sig { returns(Symbol) }
        def error_code
        end

        sig { returns(Anthropic::Organization::PluginNameTakenErrorDetails) }
        def details
        end
      end
    end
  end
end
