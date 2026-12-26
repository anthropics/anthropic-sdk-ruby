# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaSpendLimitAutoRaise < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaSpendLimitAutoRaise,
                Anthropic::Internal::AnyHash
              )
            end

          # RFC 3339 datetime at which the raise expires: the start of the limit's next
          # period. The limit keeps the raised amount until Anthropic reverts it some time
          # later, so this can be in the past.
          sig { returns(Time) }
          attr_accessor :expires_at

          # What the revert does: restore the member's earlier per-user amount, or remove
          # this limit so an inherited one applies again.
          sig do
            returns(
              Anthropic::Beta::Organization::BetaSpendLimitAutoRaiseRevertsTo::Variants
            )
          end
          attr_accessor :reverts_to

          # Tagged ID (`slir_...`) of the spend-limit increase request whose automatic
          # approval set this limit.
          sig { returns(String) }
          attr_accessor :spend_limit_increase_request_id

          # An automatic raise on a per-user limit, set when a member's spend-limit increase
          # request was approved automatically. Anthropic reverts the limit some time after
          # `expires_at`, unless it is set to a different amount first.
          sig do
            params(
              expires_at: Time,
              reverts_to:
                T.any(
                  Anthropic::Beta::Organization::BetaSpendLimitAutoRaiseRevertsToAmount::OrHash,
                  Anthropic::Beta::Organization::BetaSpendLimitAutoRaiseRevertsToInherited::OrHash
                ),
              spend_limit_increase_request_id: String
            ).returns(T.attached_class)
          end
          def self.new(
            # RFC 3339 datetime at which the raise expires: the start of the limit's next
            # period. The limit keeps the raised amount until Anthropic reverts it some time
            # later, so this can be in the past.
            expires_at:,
            # What the revert does: restore the member's earlier per-user amount, or remove
            # this limit so an inherited one applies again.
            reverts_to:,
            # Tagged ID (`slir_...`) of the spend-limit increase request whose automatic
            # approval set this limit.
            spend_limit_increase_request_id:
          )
          end

          sig do
            override.returns(
              {
                expires_at: Time,
                reverts_to:
                  Anthropic::Beta::Organization::BetaSpendLimitAutoRaiseRevertsTo::Variants,
                spend_limit_increase_request_id: String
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
