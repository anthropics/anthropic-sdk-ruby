# typed: strong

module Anthropic
  module Models
    module Organization
      SpendLimitIncreaseRequestResolution =
        SpendLimits::SpendLimitIncreaseRequestResolution

      module SpendLimits
        # How the request was resolved: `auto_approval` when it was approved automatically
        # under the organization's auto-approval setting, and `decision` for every other
        # resolution (an approve or deny call to this API, an admin's action in claude.ai,
        # or an action by Anthropic).
        module SpendLimitIncreaseRequestResolution
          extend Anthropic::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Anthropic::Organization::SpendLimits::SpendLimitIncreaseRequestDecisionResolution,
                Anthropic::Organization::SpendLimits::SpendLimitIncreaseRequestAutoApprovalResolution
              )
            end

          module Type
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Organization::SpendLimits::SpendLimitIncreaseRequestResolution::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            DECISION =
              T.let(
                :decision,
                Anthropic::Organization::SpendLimits::SpendLimitIncreaseRequestResolution::Type::TaggedSymbol
              )
            AUTO_APPROVAL =
              T.let(
                :auto_approval,
                Anthropic::Organization::SpendLimits::SpendLimitIncreaseRequestResolution::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Organization::SpendLimits::SpendLimitIncreaseRequestResolution::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          sig do
            override.returns(
              T::Array[
                Anthropic::Organization::SpendLimits::SpendLimitIncreaseRequestResolution::Variants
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
                Anthropic::Organization::SpendLimits::SpendLimitIncreaseRequestResolution::Type::OrSymbol,
              amount: String,
              currency: String,
              increase_amount: String
            ).returns(
              Anthropic::Organization::SpendLimits::SpendLimitIncreaseRequestResolution::Variants
            )
          end
          def self.new(
            type:,
            # The per-user limit the approval set, as a non-negative integer decimal string in
            # the minor unit of `currency`.
            amount: nil,
            # ISO 4217 code of the currency of `amount` and `increase_amount`.
            currency: nil,
            # What the approval added to the limit that stopped the member, as a non-negative
            # integer decimal string in the minor unit of `currency`.
            increase_amount: nil
          )
          end
        end
      end
    end
  end
end
