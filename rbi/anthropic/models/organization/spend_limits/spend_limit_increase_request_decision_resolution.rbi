# typed: strong

module Anthropic
  module Models
    module Organization
      SpendLimitIncreaseRequestDecisionResolution =
        SpendLimits::SpendLimitIncreaseRequestDecisionResolution

      module SpendLimits
        class SpendLimitIncreaseRequestDecisionResolution < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Organization::SpendLimits::SpendLimitIncreaseRequestDecisionResolution,
                Anthropic::Internal::AnyHash
              )
            end

          # Always `decision` for this variant.
          sig { returns(Symbol) }
          attr_accessor :type

          # The request was resolved in some way other than automatic approval: an approve
          # or deny call to this API, an admin's action in claude.ai, or an action by
          # Anthropic.
          sig { params(type: Symbol).returns(T.attached_class) }
          def self.new(
            # Always `decision` for this variant.
            type: :decision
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
