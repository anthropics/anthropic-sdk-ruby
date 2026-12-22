# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaIncompleteThinkingBlock < Anthropic::Internal::Type::BaseModel
        # @!attribute thinking
        #
        #   @return [String]
        required :thinking, String

        # @!attribute type
        #
        #   @return [Symbol, :incomplete_thinking]
        required :type, const: :incomplete_thinking

        # @!method initialize(thinking:, type: :incomplete_thinking)
        #   @param thinking [String]
        #   @param type [Symbol, :incomplete_thinking]
      end
    end

    BetaIncompleteThinkingBlock = Beta::BetaIncompleteThinkingBlock
  end
end
