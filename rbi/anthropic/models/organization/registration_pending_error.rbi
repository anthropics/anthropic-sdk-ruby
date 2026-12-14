# typed: strong

module Anthropic
  module Models
    module Organization
      # The Plugin version was stored but is not yet usable in claude.ai. `plugin_id`
      # and `plugin_version_id` identify what was stored.
      class RegistrationPendingError < Anthropic::Errors::ServiceUnavailableError
        sig { returns(Symbol) }
        def error_code
        end

        sig do
          returns(Anthropic::Organization::RegistrationPendingErrorDetails)
        end
        def details
        end
      end
    end
  end
end
