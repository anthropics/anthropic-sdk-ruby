# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      module SpendLimits
        class SpendLimitIncreaseRequestDecisionResolution < Anthropic::Internal::Type::BaseModel
          # @!attribute type
          #   Always `decision` for this variant.
          #
          #   @return [Symbol, :decision]
          required :type, const: :decision

          # @!method initialize(type: :decision)
          #   The request was resolved in some way other than automatic approval: an approve
          #   or deny call to this API, an admin's action in claude.ai, or an action by
          #   Anthropic.
          #
          #   @param type [Symbol, :decision] Always `decision` for this variant.
        end
      end

      SpendLimitIncreaseRequestDecisionResolution = SpendLimits::SpendLimitIncreaseRequestDecisionResolution
    end
  end
end
