# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaSpendLimitAutoRaiseRevertsToAmount < Anthropic::Internal::Type::BaseModel
          # @!attribute amount
          #   The per-user limit the member had before the raise, as a non-negative integer
          #   decimal string in the minor unit of the limit's `currency`.
          #
          #   @return [String]
          required :amount, String

          # @!attribute type
          #   Always `amount` for this variant.
          #
          #   @return [Symbol, :amount]
          required :type, const: :amount

          # @!method initialize(amount:, type: :amount)
          #   The member had a per-user limit before the raise. The revert restores this
          #   amount.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::BetaSpendLimitAutoRaiseRevertsToAmount}
          #   for more details.
          #
          #   @param amount [String] The per-user limit the member had before the raise, as a non-negative integer de
          #
          #   @param type [Symbol, :amount] Always `amount` for this variant.
        end
      end
    end
  end
end
