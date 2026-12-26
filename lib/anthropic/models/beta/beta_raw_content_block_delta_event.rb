# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaRawContentBlockDeltaEvent < Anthropic::Internal::Type::BaseModel
        # @!attribute delta
        #
        #   @return [Anthropic::Models::Beta::BetaTextDelta, Anthropic::Models::Beta::BetaInputJSONDelta, Anthropic::Models::Beta::BetaCitationsDelta, Anthropic::Models::Beta::BetaThinkingDelta, Anthropic::Models::Beta::BetaSignatureDelta, Anthropic::Models::Beta::BetaCompactionContentBlockDelta]
        required :delta, union: -> { Anthropic::Beta::BetaRawContentBlockDelta }

        # @!attribute index
        #
        #   @return [Integer]
        required :index, Integer

        # @!attribute type
        #
        #   @return [Symbol, :content_block_delta]
        required :type, const: :content_block_delta

        # @!attribute replayed
        #   `true` when the response that returned the token already showed this output.
        #
        #   @return [Boolean, nil]
        optional :replayed, Anthropic::Internal::Type::Boolean

        # @!method initialize(delta:, index:, replayed: nil, type: :content_block_delta)
        #   @param delta [Anthropic::Models::Beta::BetaTextDelta, Anthropic::Models::Beta::BetaInputJSONDelta, Anthropic::Models::Beta::BetaCitationsDelta, Anthropic::Models::Beta::BetaThinkingDelta, Anthropic::Models::Beta::BetaSignatureDelta, Anthropic::Models::Beta::BetaCompactionContentBlockDelta]
        #
        #   @param index [Integer]
        #
        #   @param replayed [Boolean] `true` when the response that returned the token already showed this output.
        #
        #   @param type [Symbol, :content_block_delta]
      end
    end

    BetaRawContentBlockDeltaEvent = Beta::BetaRawContentBlockDeltaEvent
  end
end
