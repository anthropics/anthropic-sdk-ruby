# typed: strong

module Anthropic
  module Models
    BetaToolUseStopDetails = Beta::BetaToolUseStopDetails

    module Beta
      class BetaToolUseStopDetails < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaToolUseStopDetails,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :type

        # The model called one or more tools.
        sig { params(type: Symbol).returns(T.attached_class) }
        def self.new(type: :tool_use)
        end

        sig { override.returns({ type: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
