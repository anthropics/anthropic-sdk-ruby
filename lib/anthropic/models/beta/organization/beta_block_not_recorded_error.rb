# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # The members waiting on the connector were denied, but the Connector Request
        # Block could not be recorded. Repeat the request to finish.
        class BetaBlockNotRecordedError < Anthropic::Errors::ServiceUnavailableError
          # @!method error_code
          #   @return [Symbol, :block_not_recorded]

          # @return [Anthropic::Models::Beta::Organization::BetaBlockNotRecordedErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaBlockNotRecordedErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
