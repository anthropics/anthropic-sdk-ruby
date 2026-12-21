# typed: strong

module Anthropic
  module Models
    BetaEndTurnStopDetails = Beta::BetaEndTurnStopDetails

    module Beta
      class BetaEndTurnStopDetails < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaEndTurnStopDetails,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :type

        # The model reached a natural stopping point.
        sig { params(type: Symbol).returns(T.attached_class) }
        def self.new(type: :end_turn)
        end

        sig { override.returns({ type: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
