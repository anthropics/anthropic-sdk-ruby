# typed: strong

module Anthropic
  module Models
    BetaModelContextWindowExceededStopDetails =
      Beta::BetaModelContextWindowExceededStopDetails

    module Beta
      class BetaModelContextWindowExceededStopDetails < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaModelContextWindowExceededStopDetails,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :type

        # The turn filled the model's context window.
        sig { params(type: Symbol).returns(T.attached_class) }
        def self.new(type: :model_context_window_exceeded)
        end

        sig { override.returns({ type: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
