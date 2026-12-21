# typed: strong

module Anthropic
  module Models
    BetaCompactionStopDetails = Beta::BetaCompactionStopDetails

    module Beta
      class BetaCompactionStopDetails < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaCompactionStopDetails,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :type

        # The server compacted the conversation.
        sig { params(type: Symbol).returns(T.attached_class) }
        def self.new(type: :compaction)
        end

        sig { override.returns({ type: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
