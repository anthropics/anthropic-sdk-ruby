# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaStorageCapacityReachedErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :storage_capacity_reached]
          required :error_code, const: :storage_capacity_reached

          # @!attribute field
          #   The request field at fault.
          #
          #   @return [String]
          required :field, String

          # @!method initialize(field:, error_code: :storage_capacity_reached)
          #   Anthropic has no room for this External Storage at the moment. Contact your
          #   Anthropic account team.
          #
          #   @param field [String] The request field at fault.
          #
          #   @param error_code [Symbol, :storage_capacity_reached]
        end
      end
    end
  end
end
