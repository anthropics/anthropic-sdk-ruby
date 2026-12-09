# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaWaitTool20261101 < Anthropic::Internal::Type::BaseModel
        # @!attribute name
        #   Name of the tool.
        #
        #   This is how the tool will be called by the model and in `tool_use` blocks.
        #
        #   @return [Symbol, :wait]
        required :name, const: :wait

        # @!attribute type
        #
        #   @return [Symbol, :wait_20261101]
        required :type, const: :wait_20261101

        # @!attribute cache_control
        #   Create a cache control breakpoint at this content block.
        #
        #   @return [Anthropic::Models::Beta::BetaCacheControlEphemeral, nil]
        optional :cache_control, -> { Anthropic::Beta::BetaCacheControlEphemeral }, nil?: true

        # @!attribute max_wait_seconds
        #   The longest that one wait may last, in seconds. The model is told this limit.
        #   The API does not enforce it, so your code must end the wait.
        #
        #   @return [Integer, nil]
        optional :max_wait_seconds, Integer

        # @!method initialize(cache_control: nil, max_wait_seconds: nil, name: :wait, type: :wait_20261101)
        #   The tool that the model calls when it has nothing to do until a running tool
        #   call has a result.
        #
        #   Declare it from the first request of a conversation, so that `tools` does not
        #   change midway. A request must declare it once `messages` holds a `tool_result`
        #   whose `status` is `running`, or a later result for the same call.
        #
        #   The API does not wait. After a `wait` call, send your next request when a result
        #   is ready, or when any `timeout_seconds` in the `wait` call's input or your
        #   `max_wait_seconds` has passed. In that request, answer the `wait` call with a
        #   `tool_result` of its own, and send each ready result as a `tool_result` with the
        #   `tool_use_id` of the call that it belongs to.
        #
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Beta::BetaWaitTool20261101} for more details.
        #
        #   @param cache_control [Anthropic::Models::Beta::BetaCacheControlEphemeral, nil] Create a cache control breakpoint at this content block.
        #
        #   @param max_wait_seconds [Integer] The longest that one wait may last, in seconds. The model is told this limit. Th
        #
        #   @param name [Symbol, :wait] Name of the tool.
        #
        #   @param type [Symbol, :wait_20261101]
      end
    end

    BetaWaitTool20261101 = Beta::BetaWaitTool20261101
  end
end
