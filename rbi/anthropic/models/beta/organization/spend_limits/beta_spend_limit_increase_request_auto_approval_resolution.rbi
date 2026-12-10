# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module SpendLimits
          class BetaSpendLimitIncreaseRequestAutoApprovalResolution < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestAutoApprovalResolution,
                  Anthropic::Internal::AnyHash
                )
              end

            # The per-user limit the approval set, as a non-negative integer decimal string in
            # the minor unit of `currency`.
            sig { returns(String) }
            attr_accessor :amount

            # ISO 4217 code of the currency of `amount` and `increase_amount`.
            sig { returns(String) }
            attr_accessor :currency

            # What the approval added to the limit that stopped the member, as a non-negative
            # integer decimal string in the minor unit of `currency`.
            sig { returns(String) }
            attr_accessor :increase_amount

            # Always `auto_approval` for this variant.
            sig { returns(Symbol) }
            attr_accessor :type

            # The request was approved automatically under the organization's auto-approval
            # setting. The member's per-user limit for the request's `period` was raised by a
            # fixed amount for the rest of that period. While the raise is in place, that
            # limit's `auto_raise` field says when it expires.
            sig do
              params(
                amount: String,
                currency: String,
                increase_amount: String,
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # The per-user limit the approval set, as a non-negative integer decimal string in
              # the minor unit of `currency`.
              amount:,
              # ISO 4217 code of the currency of `amount` and `increase_amount`.
              currency:,
              # What the approval added to the limit that stopped the member, as a non-negative
              # integer decimal string in the minor unit of `currency`.
              increase_amount:,
              # Always `auto_approval` for this variant.
              type: :auto_approval
            )
            end

            sig do
              override.returns(
                {
                  amount: String,
                  currency: String,
                  increase_amount: String,
                  type: Symbol
                }
              )
            end
            def to_hash
            end
          end
        end
      end
    end
  end
end
