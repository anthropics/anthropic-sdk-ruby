# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module SpendLimits
          class BetaSpendLimitIncreaseRequestAutoApprovalResolution < Anthropic::Internal::Type::BaseModel
            # @!attribute amount
            #   The per-user limit the approval set, as a non-negative integer decimal string in
            #   the minor unit of `currency`.
            #
            #   @return [String]
            required :amount, String

            # @!attribute currency
            #   ISO 4217 code of the currency of `amount` and `increase_amount`.
            #
            #   @return [String]
            required :currency, String

            # @!attribute increase_amount
            #   What the approval added to the limit that stopped the member, as a non-negative
            #   integer decimal string in the minor unit of `currency`.
            #
            #   @return [String]
            required :increase_amount, String

            # @!attribute type
            #   Always `auto_approval` for this variant.
            #
            #   @return [Symbol, :auto_approval]
            required :type, const: :auto_approval

            # @!method initialize(amount:, currency:, increase_amount:, type: :auto_approval)
            #   The request was approved automatically under the organization's auto-approval
            #   setting. The member's per-user limit for the request's `period` was raised by a
            #   fixed amount for the rest of that period. While the raise is in place, that
            #   limit's `auto_raise` field says when it expires.
            #
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestAutoApprovalResolution}
            #   for more details.
            #
            #   @param amount [String] The per-user limit the approval set, as a non-negative integer decimal string in
            #
            #   @param currency [String] ISO 4217 code of the currency of `amount` and `increase_amount`.
            #
            #   @param increase_amount [String] What the approval added to the limit that stopped the member, as a non-negative
            #
            #   @param type [Symbol, :auto_approval] Always `auto_approval` for this variant.
          end
        end
      end
    end
  end
end
