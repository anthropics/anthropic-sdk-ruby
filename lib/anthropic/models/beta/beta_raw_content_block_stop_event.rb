# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaRawContentBlockStopEvent < Anthropic::Internal::Type::BaseModel
        # @!attribute index
        #
        #   @return [Integer]
        required :index, Integer

        # @!attribute type
        #
        #   @return [Symbol, :content_block_stop]
        required :type, const: :content_block_stop

        # @!attribute incomplete
        #   `true` when the block is left out of `content`, because the response stopped or
        #   a fallback model took over before the block was complete. A `fallback` block
        #   that follows has the same `index`. Do not run an incomplete `tool_use` block, or
        #   parse the input of an incomplete `tool_use`, `server_tool_use` or `mcp_tool_use`
        #   block. `false` when the block is in `content`.
        #
        #   @return [Boolean, nil]
        optional :incomplete, Anthropic::Internal::Type::Boolean

        # @!method initialize(index:, incomplete: nil, type: :content_block_stop)
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Beta::BetaRawContentBlockStopEvent} for more details.
        #
        #   @param index [Integer]
        #
        #   @param incomplete [Boolean] `true` when the block is left out of `content`, because the response stopped or…
        #
        #   @param type [Symbol, :content_block_stop]
      end
    end

    BetaRawContentBlockStopEvent = Beta::BetaRawContentBlockStopEvent
  end
end
