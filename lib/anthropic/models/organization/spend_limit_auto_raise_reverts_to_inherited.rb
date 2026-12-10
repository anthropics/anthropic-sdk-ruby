# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      class SpendLimitAutoRaiseRevertsToInherited < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #   Always `inherited` for this variant.
        #
        #   @return [Symbol, :inherited]
        required :type, const: :inherited

        # @!method initialize(type: :inherited)
        #   The member had no per-user limit for this period before the raise. The revert
        #   removes this limit, and any inherited limit applies again.
        #
        #   @param type [Symbol, :inherited] Always `inherited` for this variant.
      end
    end
  end
end
