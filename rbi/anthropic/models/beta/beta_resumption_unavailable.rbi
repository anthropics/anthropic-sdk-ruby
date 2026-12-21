# typed: strong

module Anthropic
  module Models
    BetaResumptionUnavailable = Beta::BetaResumptionUnavailable

    module Beta
      class BetaResumptionUnavailable < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaResumptionUnavailable,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :type

        # This stop has no token.
        sig { params(type: Symbol).returns(T.attached_class) }
        def self.new(type: :unavailable)
        end

        sig { override.returns({ type: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
