# typed: strong

module Anthropic
  module Models
    BetaRawContentBlockStopEvent = Beta::BetaRawContentBlockStopEvent

    module Beta
      class BetaRawContentBlockStopEvent < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaRawContentBlockStopEvent,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Integer) }
        attr_accessor :index

        sig { returns(Symbol) }
        attr_accessor :type

        # `true` when the block is left out of `content`, because the response stopped or
        # a fallback model took over before the block was complete. A `fallback` block
        # that follows has the same `index`. Do not run an incomplete `tool_use` block, or
        # parse the input of an incomplete `tool_use`, `server_tool_use` or `mcp_tool_use`
        # block. `false` when the block is in `content`.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :incomplete

        sig { params(incomplete: T::Boolean).void }
        attr_writer :incomplete

        sig do
          params(index: Integer, incomplete: T::Boolean, type: Symbol).returns(
            T.attached_class
          )
        end
        def self.new(
          index:,
          # `true` when the block is left out of `content`, because the response stopped or
          # a fallback model took over before the block was complete. A `fallback` block
          # that follows has the same `index`. Do not run an incomplete `tool_use` block, or
          # parse the input of an incomplete `tool_use`, `server_tool_use` or `mcp_tool_use`
          # block. `false` when the block is in `content`.
          incomplete: nil,
          type: :content_block_stop
        )
        end

        sig do
          override.returns(
            { index: Integer, type: Symbol, incomplete: T::Boolean }
          )
        end
        def to_hash
        end
      end
    end
  end
end
