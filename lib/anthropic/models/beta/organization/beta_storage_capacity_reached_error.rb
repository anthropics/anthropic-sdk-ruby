# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # Anthropic has no room for this External Storage at the moment. Contact your
        # Anthropic account team.
        class BetaStorageCapacityReachedError < Anthropic::Errors::BadRequestError
          # @!method error_code
          #   @return [Symbol, :storage_capacity_reached]

          # @return [Anthropic::Models::Beta::Organization::BetaStorageCapacityReachedErrorDetails]
          def details
            Anthropic::Internal::Type::Converter.coerce(
              Anthropic::Beta::Organization::BetaStorageCapacityReachedErrorDetails,
              Anthropic::Internal::Util.dig(body, [:error, :details])
            )
          end
        end
      end
    end
  end
end
