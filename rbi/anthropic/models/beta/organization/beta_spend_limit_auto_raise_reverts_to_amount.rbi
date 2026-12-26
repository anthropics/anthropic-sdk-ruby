# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaSpendLimitAutoRaiseRevertsToAmount < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaSpendLimitAutoRaiseRevertsToAmount,
                Anthropic::Internal::AnyHash
              )
            end

          # The per-user limit the member had before the raise, as a non-negative integer
          # decimal string in the minor unit of the limit's `currency`.
          sig { returns(String) }
          attr_accessor :amount

          # Always `amount` for this variant.
          sig { returns(Symbol) }
          attr_accessor :type

          # The member had a per-user limit before the raise. The revert restores this
          # amount.
          sig { params(amount: String, type: Symbol).returns(T.attached_class) }
          def self.new(
            # The per-user limit the member had before the raise, as a non-negative integer
            # decimal string in the minor unit of the limit's `currency`.
            amount:,
            # Always `amount` for this variant.
            type: :amount
          )
          end

          sig { override.returns({ amount: String, type: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
