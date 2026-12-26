# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaCompactionStopDetails < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, :compaction]
        required :type, const: :compaction

        # @!method initialize(type: :compaction)
        #   The server compacted the conversation.
        #
        #   @param type [Symbol, :compaction]
      end
    end

    BetaCompactionStopDetails = Beta::BetaCompactionStopDetails
  end
end
