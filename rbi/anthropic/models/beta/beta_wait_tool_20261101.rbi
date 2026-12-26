# typed: strong

module Anthropic
  module Models
    BetaWaitTool20261101 = Beta::BetaWaitTool20261101

    module Beta
      class BetaWaitTool20261101 < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaWaitTool20261101,
              Anthropic::Internal::AnyHash
            )
          end

        # Name of the tool.
        #
        # This is how the tool will be called by the model and in `tool_use` blocks.
        sig { returns(Symbol) }
        attr_accessor :name

        sig { returns(Symbol) }
        attr_accessor :type

        # Create a cache control breakpoint at this content block.
        sig { returns(T.nilable(Anthropic::Beta::BetaCacheControlEphemeral)) }
        attr_reader :cache_control

        sig do
          params(
            cache_control:
              T.nilable(Anthropic::Beta::BetaCacheControlEphemeral::OrHash)
          ).void
        end
        attr_writer :cache_control

        # The longest that one wait may last, in seconds. The model is told this limit.
        # The API does not enforce it, so your code must end the wait.
        sig { returns(T.nilable(Integer)) }
        attr_reader :max_wait_seconds

        sig { params(max_wait_seconds: Integer).void }
        attr_writer :max_wait_seconds

        # The tool that the model calls when it has nothing to do until a running tool
        # call has a result.
        #
        # Declare it from the first request of a conversation, so that `tools` does not
        # change midway. A request must declare it once `messages` holds a `tool_result`
        # whose `status` is `running`, or a later result for the same call.
        #
        # The API does not wait. After a `wait` call, send your next request when a result
        # is ready, or when any `timeout_seconds` in the `wait` call's input or your
        # `max_wait_seconds` has passed. In that request, answer the `wait` call with a
        # `tool_result` of its own, and send each ready result as a `tool_result` with the
        # `tool_use_id` of the call that it belongs to.
        sig do
          params(
            cache_control:
              T.nilable(Anthropic::Beta::BetaCacheControlEphemeral::OrHash),
            max_wait_seconds: Integer,
            name: Symbol,
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # Create a cache control breakpoint at this content block.
          cache_control: nil,
          # The longest that one wait may last, in seconds. The model is told this limit.
          # The API does not enforce it, so your code must end the wait.
          max_wait_seconds: nil,
          # Name of the tool.
          #
          # This is how the tool will be called by the model and in `tool_use` blocks.
          name: :wait,
          type: :wait_20261101
        )
        end

        sig do
          override.returns(
            {
              name: Symbol,
              type: Symbol,
              cache_control:
                T.nilable(Anthropic::Beta::BetaCacheControlEphemeral),
              max_wait_seconds: Integer
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
