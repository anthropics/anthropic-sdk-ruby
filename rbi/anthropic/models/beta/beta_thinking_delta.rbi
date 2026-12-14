# typed: strong

module Anthropic
  module Models
    BetaThinkingDelta = Beta::BetaThinkingDelta

    module Beta
      class BetaThinkingDelta < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaThinkingDelta,
              Anthropic::Internal::AnyHash
            )
          end

        # Estimated number of thinking tokens generated since the previous count in this
        # response. Sum the values across the response's `thinking_delta` events for a
        # progress indicator. Present whenever the `thinking-token-count-2026-05-13` beta
        # is set; `null` unless thinking text is being withheld (for example, when
        # `thinking.display` is `"omitted"`) and a count is due. Each count is a
        # non-negative multiple of a fixed quantum and the cadence is rate-limited, so
        # this is a deliberately lossy display hint, not a billable count;
        # `usage.output_tokens` remains authoritative.
        sig { returns(T.nilable(Integer)) }
        attr_accessor :estimated_tokens

        # The incremental `thinking` text for this content block. Concatenate the
        # `thinking` values of successive `thinking_delta` events to assemble the block's
        # full `thinking` value.
        sig { returns(String) }
        attr_accessor :thinking

        sig { returns(Symbol) }
        attr_accessor :type

        sig do
          params(
            estimated_tokens: T.nilable(Integer),
            thinking: String,
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # Estimated number of thinking tokens generated since the previous count in this
          # response. Sum the values across the response's `thinking_delta` events for a
          # progress indicator. Present whenever the `thinking-token-count-2026-05-13` beta
          # is set; `null` unless thinking text is being withheld (for example, when
          # `thinking.display` is `"omitted"`) and a count is due. Each count is a
          # non-negative multiple of a fixed quantum and the cadence is rate-limited, so
          # this is a deliberately lossy display hint, not a billable count;
          # `usage.output_tokens` remains authoritative.
          estimated_tokens:,
          # The incremental `thinking` text for this content block. Concatenate the
          # `thinking` values of successive `thinking_delta` events to assemble the block's
          # full `thinking` value.
          thinking:,
          type: :thinking_delta
        )
        end

        sig do
          override.returns(
            {
              estimated_tokens: T.nilable(Integer),
              thinking: String,
              type: Symbol
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
