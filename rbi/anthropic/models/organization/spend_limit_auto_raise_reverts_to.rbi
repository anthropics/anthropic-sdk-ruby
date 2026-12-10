# typed: strong

module Anthropic
  module Models
    module Organization
      # What the revert does: restore the member's earlier per-user amount, or remove
      # this limit so an inherited one applies again.
      module SpendLimitAutoRaiseRevertsTo
        extend Anthropic::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Anthropic::Organization::SpendLimitAutoRaiseRevertsToAmount,
              Anthropic::Organization::SpendLimitAutoRaiseRevertsToInherited
            )
          end

        module Type
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Anthropic::Organization::SpendLimitAutoRaiseRevertsTo::Type
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          AMOUNT =
            T.let(
              :amount,
              Anthropic::Organization::SpendLimitAutoRaiseRevertsTo::Type::TaggedSymbol
            )
          INHERITED =
            T.let(
              :inherited,
              Anthropic::Organization::SpendLimitAutoRaiseRevertsTo::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Organization::SpendLimitAutoRaiseRevertsTo::Type::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        sig do
          override.returns(
            T::Array[
              Anthropic::Organization::SpendLimitAutoRaiseRevertsTo::Variants
            ]
          )
        end
        def self.variants
        end

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        sig do
          params(
            type:
              Anthropic::Organization::SpendLimitAutoRaiseRevertsTo::Type::OrSymbol,
            amount: String
          ).returns(
            Anthropic::Organization::SpendLimitAutoRaiseRevertsTo::Variants
          )
        end
        def self.new(
          type:,
          # The per-user limit the member had before the raise, as a non-negative integer
          # decimal string in the minor unit of the limit's `currency`.
          amount: nil
        )
        end
      end
    end
  end
end
