# typed: strong

module Anthropic
  module Models
    BetaStopSequenceStopDetails = Beta::BetaStopSequenceStopDetails

    module Beta
      class BetaStopSequenceStopDetails < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaStopSequenceStopDetails,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :type

        # The model wrote a stop sequence.
        sig { params(type: Symbol).returns(T.attached_class) }
        def self.new(type: :stop_sequence)
        end

        sig { override.returns({ type: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
