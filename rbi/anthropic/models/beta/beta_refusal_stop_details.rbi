# typed: strong

module Anthropic
  module Models
    BetaRefusalStopDetails = Beta::BetaRefusalStopDetails

    module Beta
      class BetaRefusalStopDetails < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaRefusalStopDetails,
              Anthropic::Internal::AnyHash
            )
          end

        # The policy category that triggered the refusal.
        #
        # `null` when the refusal doesn't map to a named category.
        sig do
          returns(
            T.nilable(
              Anthropic::Beta::BetaRefusalStopDetails::Category::TaggedSymbol
            )
          )
        end
        attr_accessor :category

        # Human-readable explanation of the refusal.
        #
        # This text is not guaranteed to be stable. `null` when no explanation is
        # available for the category.
        sig { returns(T.nilable(String)) }
        attr_accessor :explanation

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
        sig { returns(T.nilable(String)) }
        attr_accessor :fallback_credit_token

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
        sig { returns(T.nilable(T::Boolean)) }
        attr_accessor :fallback_has_prefill_claim

        # The server's suggested retry target for this refusal. Populated when a fallback
        # attempt could not be made (the fallback model's rate limit was exhausted, or it
        # was overloaded); names the fallback model the caller can retry directly. Null
        # otherwise.
        sig { returns(T.nilable(String)) }
        attr_accessor :recommended_model

        # Whether another model can take over the turn with a token. `null` when the
        # request does not enable `resumption`. When it is set, `fallback_credit_token`
        # and `fallback_has_prefill_claim` are `null`.
        sig do
          returns(
            T.nilable(
              Anthropic::Beta::BetaRefusalStopDetailsResumption::Variants
            )
          )
        end
        attr_accessor :resumption

        sig { returns(Symbol) }
        attr_accessor :type

        # Structured information about a refusal.
        sig do
          params(
            category:
              T.nilable(
                Anthropic::Beta::BetaRefusalStopDetails::Category::OrSymbol
              ),
            explanation: T.nilable(String),
            fallback_credit_token: T.nilable(String),
            fallback_has_prefill_claim: T.nilable(T::Boolean),
            recommended_model: T.nilable(String),
            resumption:
              T.nilable(
                T.any(
                  Anthropic::Beta::BetaResumptionAvailableOnOtherModel::OrHash,
                  Anthropic::Beta::BetaResumptionUnavailable::OrHash
                )
              ),
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # The policy category that triggered the refusal.
          #
          # `null` when the refusal doesn't map to a named category.
          category:,
          # Human-readable explanation of the refusal.
          #
          # This text is not guaranteed to be stable. `null` when no explanation is
          # available for the category.
          explanation:,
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
          fallback_credit_token:,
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
          fallback_has_prefill_claim:,
          # The server's suggested retry target for this refusal. Populated when a fallback
          # attempt could not be made (the fallback model's rate limit was exhausted, or it
          # was overloaded); names the fallback model the caller can retry directly. Null
          # otherwise.
          recommended_model:,
          # Whether another model can take over the turn with a token. `null` when the
          # request does not enable `resumption`. When it is set, `fallback_credit_token`
          # and `fallback_has_prefill_claim` are `null`.
          resumption:,
          type: :refusal
        )
        end

        sig do
          override.returns(
            {
              category:
                T.nilable(
                  Anthropic::Beta::BetaRefusalStopDetails::Category::TaggedSymbol
                ),
              explanation: T.nilable(String),
              fallback_credit_token: T.nilable(String),
              fallback_has_prefill_claim: T.nilable(T::Boolean),
              recommended_model: T.nilable(String),
              resumption:
                T.nilable(
                  Anthropic::Beta::BetaRefusalStopDetailsResumption::Variants
                ),
              type: Symbol
            }
          )
        end
        def to_hash
        end

        # The policy category that triggered the refusal.
        #
        # `null` when the refusal doesn't map to a named category.
        module Category
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Anthropic::Beta::BetaRefusalStopDetails::Category)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # The request could enable cyber harm, such as malware or exploit development. Benign cybersecurity work can also trigger this category.
          CYBER =
            T.let(
              :cyber,
              Anthropic::Beta::BetaRefusalStopDetails::Category::TaggedSymbol
            )

          # The request could enable biological harm, such as dangerous lab methods. Beneficial life sciences work can also trigger this category.
          BIO =
            T.let(
              :bio,
              Anthropic::Beta::BetaRefusalStopDetails::Category::TaggedSymbol
            )

          # The request may involve work that could speed up frontier AI development. Adjacent AI research work can also trigger this category.
          FRONTIER_LLM =
            T.let(
              :frontier_llm,
              Anthropic::Beta::BetaRefusalStopDetails::Category::TaggedSymbol
            )

          # The request asks the model to reproduce its internal reasoning in the response text. To get reasoning in a structured form instead, use [adaptive thinking](https://platform.claude.com/docs/en/build-with-claude/adaptive-thinking).
          REASONING_EXTRACTION =
            T.let(
              :reasoning_extraction,
              Anthropic::Beta::BetaRefusalStopDetails::Category::TaggedSymbol
            )

          # The request could be related to an area that was determined as harmful. Benign work might sometimes trigger this category.
          GENERAL_HARMS =
            T.let(
              :general_harms,
              Anthropic::Beta::BetaRefusalStopDetails::Category::TaggedSymbol
            )

          # The request could help with research aimed at breaking widely used cryptography deployed in real-world systems, including legacy or deprecated schemes, or at solving the math problems that this cryptography relies on. Benign math and cybersecurity work can also trigger this category.
          CRYPTANALYSIS =
            T.let(
              :cryptanalysis,
              Anthropic::Beta::BetaRefusalStopDetails::Category::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::BetaRefusalStopDetails::Category::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
