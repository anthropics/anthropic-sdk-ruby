# typed: strong

module Anthropic
  module Models
    BetaStopDetails = Beta::BetaStopDetails

    module Beta
      module BetaStopDetails
        extend Anthropic::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaRefusalStopDetails,
              Anthropic::Beta::BetaPauseStopDetails,
              Anthropic::Beta::BetaMaxTokensStopDetails,
              Anthropic::Beta::BetaServerTimeoutStopDetails,
              Anthropic::Beta::BetaEndTurnStopDetails,
              Anthropic::Beta::BetaToolUseStopDetails,
              Anthropic::Beta::BetaStopSequenceStopDetails,
              Anthropic::Beta::BetaCompactionStopDetails,
              Anthropic::Beta::BetaModelContextWindowExceededStopDetails,
              Anthropic::Beta::BetaSchemaEnforcementFailedStopDetails
            )
          end

        module Type
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Anthropic::Beta::BetaStopDetails::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          REFUSAL =
            T.let(
              :refusal,
              Anthropic::Beta::BetaStopDetails::Type::TaggedSymbol
            )
          PAUSE_TURN =
            T.let(
              :pause_turn,
              Anthropic::Beta::BetaStopDetails::Type::TaggedSymbol
            )
          MAX_TOKENS =
            T.let(
              :max_tokens,
              Anthropic::Beta::BetaStopDetails::Type::TaggedSymbol
            )
          SERVER_TIMEOUT =
            T.let(
              :server_timeout,
              Anthropic::Beta::BetaStopDetails::Type::TaggedSymbol
            )
          END_TURN =
            T.let(
              :end_turn,
              Anthropic::Beta::BetaStopDetails::Type::TaggedSymbol
            )
          TOOL_USE =
            T.let(
              :tool_use,
              Anthropic::Beta::BetaStopDetails::Type::TaggedSymbol
            )
          STOP_SEQUENCE =
            T.let(
              :stop_sequence,
              Anthropic::Beta::BetaStopDetails::Type::TaggedSymbol
            )
          COMPACTION =
            T.let(
              :compaction,
              Anthropic::Beta::BetaStopDetails::Type::TaggedSymbol
            )
          MODEL_CONTEXT_WINDOW_EXCEEDED =
            T.let(
              :model_context_window_exceeded,
              Anthropic::Beta::BetaStopDetails::Type::TaggedSymbol
            )
          SCHEMA_ENFORCEMENT_FAILED =
            T.let(
              :schema_enforcement_failed,
              Anthropic::Beta::BetaStopDetails::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[Anthropic::Beta::BetaStopDetails::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        sig do
          override.returns(T::Array[Anthropic::Beta::BetaStopDetails::Variants])
        end
        def self.variants
        end

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        sig do
          params(
            type: Anthropic::Beta::BetaStopDetails::Type::OrSymbol,
            category:
              T.nilable(
                Anthropic::Beta::BetaRefusalStopDetails::Category::OrSymbol
              ),
            explanation: T.nilable(String),
            fallback_credit_token: T.nilable(String),
            fallback_has_prefill_claim: T.nilable(T::Boolean),
            recommended_model: T.nilable(String),
            resumption:
              T.any(
                T.nilable(
                  T.any(
                    Anthropic::Beta::BetaResumptionAvailableOnOtherModel::OrHash,
                    Anthropic::Beta::BetaResumptionUnavailable::OrHash
                  )
                ),
                T.any(
                  Anthropic::Beta::BetaResumptionAvailable::OrHash,
                  Anthropic::Beta::BetaResumptionUnavailable::OrHash
                )
              )
          ).returns(Anthropic::Beta::BetaStopDetails::Variants)
        end
        def self.new(
          type:,
          # The policy category that triggered the refusal.
          #
          # `null` when the refusal doesn't map to a named category.
          category: nil,
          # Human-readable explanation of the refusal.
          #
          # This text is not guaranteed to be stable. `null` when no explanation is
          # available for the category.
          explanation: nil,
          # Opaque code that refunds the cache-miss cost when retrying this refused request
          # on the fallback model. Pass it as `fallback_credit_token` on the retry request.
          # Expires 5 minutes after the refusal.
          #
          # The retry is sent either with the same request body (`system`, `messages`,
          # `tools`, and other render-shaping fields), or with the same body plus one
          # appended `assistant` message whose content is the partial text (with any
          # trailing whitespace stripped from the final text block) and paired server-tool
          # blocks from this refusal — which also authorizes that appended turn as an
          # assistant-prefill continuation on models that otherwise disallow prefill. A
          # token minted mid-server-tool-loop whose partial content was continuable may only
          # be redeemed the second way — if a same-body retry is rejected with a 400 saying
          # the token must be redeemed by continuing the partial response, retry the second
          # way instead. Either way: same workspace, same platform; a mismatch is a 400.
          # Resending a token for an already-warm prefix is permitted but yields no
          # additional credit.
          #
          # `null` when the refused model isn't eligible for a fallback credit.
          fallback_credit_token: nil,
          # Whether the accompanying `fallback_credit_token` may be redeemed with the
          # appended-assistant retry form. Only set when `fallback_credit_token` is present.
          #
          # `true`: retry by resending the same request body plus one appended `assistant`
          # message whose content is this response's `content` with any trailing whitespace
          # stripped from the final text block and unpaired `tool_use` blocks omitted (the
          # same appended-turn shape described on `fallback_credit_token`), with the token
          # attached. `false`: retry by resending the original request body unchanged, with
          # the token attached — the appended-assistant form is not available for this
          # refusal (no continuable partial content, or the request uses `output_format` or
          # a `tool_choice` that forces tool use). One exception: when the request used
          # `output_format` or a forced `tool_choice` and the refusal arrived after server
          # tools (including MCP connector tools) had already executed, the token may not be
          # redeemable by either retry form; if the exact-body retry is then rejected with a
          # 400 saying the token must be redeemed by continuing the partial response,
          # discard the token and retry without it.
          #
          # Advisory: if an appended-assistant retry is rejected with a 400 despite `true`,
          # fall back to resending the original request body with the token.
          fallback_has_prefill_claim: nil,
          # The server's suggested retry target for this refusal. Populated when a fallback
          # attempt could not be made (the fallback model's rate limit was exhausted, or it
          # was overloaded); names the fallback model the caller can retry directly. Null
          # otherwise.
          recommended_model: nil,
          # Whether another model can take over the turn with a token. `null` when the
          # request does not enable `resumption`. When it is set, `fallback_credit_token`
          # and `fallback_has_prefill_claim` are `null`.
          resumption: nil
        )
        end
      end
    end
  end
end
