# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      # The Plugin version was stored but is not yet usable in claude.ai. `plugin_id`
      # and `plugin_version_id` identify what was stored.
      class RegistrationPendingError < Anthropic::Errors::ServiceUnavailableError
        # @!method error_code
        #   @return [Symbol, :registration_pending]

        # @return [Anthropic::Models::Organization::RegistrationPendingErrorDetails]
        def details
          Anthropic::Internal::Type::Converter.coerce(
            Anthropic::Organization::RegistrationPendingErrorDetails,
            Anthropic::Internal::Util.dig(body, [:error, :details])
          )
        end
      end
    end
  end
end
