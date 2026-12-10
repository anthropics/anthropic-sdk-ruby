# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaSpendLimitAutoRaiseRevertsToInherited < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaSpendLimitAutoRaiseRevertsToInherited,
                Anthropic::Internal::AnyHash
              )
            end

          # Always `inherited` for this variant.
          sig { returns(Symbol) }
          attr_accessor :type

          # The member had no per-user limit for this period before the raise. The revert
          # removes this limit, and any inherited limit applies again.
          sig { params(type: Symbol).returns(T.attached_class) }
          def self.new(
            # Always `inherited` for this variant.
            type: :inherited
          )
          end

          sig { override.returns({ type: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
