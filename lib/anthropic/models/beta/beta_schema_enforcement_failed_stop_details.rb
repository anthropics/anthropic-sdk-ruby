# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaSchemaEnforcementFailedStopDetails < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, :schema_enforcement_failed]
        required :type, const: :schema_enforcement_failed

        # @!method initialize(type: :schema_enforcement_failed)
        #   The model's output didn't match your schema.
        #
        #   @param type [Symbol, :schema_enforcement_failed]
      end
    end

    BetaSchemaEnforcementFailedStopDetails = Beta::BetaSchemaEnforcementFailedStopDetails
  end
end
