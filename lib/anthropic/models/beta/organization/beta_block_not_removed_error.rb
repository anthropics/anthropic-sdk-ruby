# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # The connector was enabled and the Connector Request approved, but its Connector
        # Request Block could not be removed. Repeat the request, or delete the block, to
        # finish.
        class BetaBlockNotRemovedError < Anthropic::Errors::ServiceUnavailableError
          # @!method error_code
          #   @return [Symbol, :block_not_removed]

          # @return [Anthropic::Models::Beta::Organization::BetaBlockNotRemovedErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaBlockNotRemovedErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
