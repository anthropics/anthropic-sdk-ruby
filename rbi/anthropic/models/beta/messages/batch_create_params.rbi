# typed: strong

module Anthropic
  module Models
    module Beta
      module Messages
        class BatchCreateParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Messages::BatchCreateParams,
                Anthropic::Internal::AnyHash
              )
            end

          # List of requests for prompt completion. Each is an individual request to create
          # a Message.
          sig do
            returns(
              T::Array[Anthropic::Beta::Messages::BatchCreateParams::Request]
            )
          end
          attr_accessor :requests

          # Optional header to specify the beta version(s) you want to use.
          sig do
            returns(
              T.nilable(
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
              )
            )
          end
          attr_reader :betas

          sig do
            params(
              betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
            ).void
          end
          attr_writer :betas

          # The user profile ID to attribute the requests in this batch to. Use when acting
          # on behalf of a party other than your organization. Applies to every request in
          # the batch; an individual request whose `user_profile_id` body field conflicts
          # with this header is errored.
          sig { returns(T.nilable(String)) }
          attr_reader :user_profile_id

          sig { params(user_profile_id: String).void }
          attr_writer :user_profile_id

          # Optional header to select the Workspace for this request. The value is a
          # Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
          #
          # Only needed for credentials that can act on more than one Workspace. A
          # credential that belongs to a specific Workspace may omit it; if sent, it must
          # match that Workspace.
          sig { returns(T.nilable(String)) }
          attr_reader :workspace_id

          sig { params(workspace_id: String).void }
          attr_writer :workspace_id

          sig do
            params(
              requests:
                T::Array[
                  Anthropic::Beta::Messages::BatchCreateParams::Request::OrHash
                ],
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              user_profile_id: String,
              workspace_id: String,
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # List of requests for prompt completion. Each is an individual request to create
            # a Message.
            requests:,
            # Optional header to specify the beta version(s) you want to use.
            betas: nil,
            # The user profile ID to attribute the requests in this batch to. Use when acting
            # on behalf of a party other than your organization. Applies to every request in
            # the batch; an individual request whose `user_profile_id` body field conflicts
            # with this header is errored.
            user_profile_id: nil,
            # Optional header to select the Workspace for this request. The value is a
            # Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
            #
            # Only needed for credentials that can act on more than one Workspace. A
            # credential that belongs to a specific Workspace may omit it; if sent, it must
            # match that Workspace.
            workspace_id: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                requests:
                  T::Array[
                    Anthropic::Beta::Messages::BatchCreateParams::Request
                  ],
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                user_profile_id: String,
                workspace_id: String,
                request_options: Anthropic::RequestOptions
              }
            )
          end
          def to_hash
          end

          class Request < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Messages::BatchCreateParams::Request,
                  Anthropic::Internal::AnyHash
                )
              end

            # Developer-provided ID created for each request in a Message Batch. Useful for
            # matching results to requests, as results may be given out of request order.
            #
            # Must be unique for each request within the Message Batch.
            sig { returns(String) }
            attr_accessor :custom_id

            # Messages API creation parameters for the individual request.
            #
            # See the
            # [Messages API reference](https://platform.claude.com/docs/en/api/messages) for
            # full documentation on available parameters.
            sig do
              returns(
                Anthropic::Beta::Messages::BatchCreateParams::Request::Params
              )
            end
            attr_reader :params

            sig do
              params(
                params:
                  Anthropic::Beta::Messages::BatchCreateParams::Request::Params::OrHash
              ).void
            end
            attr_writer :params

            sig do
              params(
                custom_id: String,
                params:
                  Anthropic::Beta::Messages::BatchCreateParams::Request::Params::OrHash
              ).returns(T.attached_class)
            end
            def self.new(
              # Developer-provided ID created for each request in a Message Batch. Useful for
              # matching results to requests, as results may be given out of request order.
              #
              # Must be unique for each request within the Message Batch.
              custom_id:,
              # Messages API creation parameters for the individual request.
              #
              # See the
              # [Messages API reference](https://platform.claude.com/docs/en/api/messages) for
              # full documentation on available parameters.
              params:
            )
            end

            sig do
              override.returns(
                {
                  custom_id: String,
                  params:
                    Anthropic::Beta::Messages::BatchCreateParams::Request::Params
                }
              )
            end
            def to_hash
            end

            class Params < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Messages::BatchCreateParams::Request::Params,
                    Anthropic::Internal::AnyHash
                  )
                end

              # The maximum number of tokens to generate before stopping.
              #
              # Note that our models may stop _before_ reaching this maximum. The limit applies
              # to each call to the requested model. A request that uses server tools can call
              # the model more than once, so `usage.output_tokens` can exceed `max_tokens`.
              #
              # Set to `0` to populate the
              # [prompt cache](https://platform.claude.com/docs/en/build-with-claude/prompt-caching#pre-warming-the-cache)
              # without generating a response.
              #
              # Different models have different maximum values for this parameter. See
              # [models](https://platform.claude.com/docs/en/about-claude/models/overview) for
              # details.
              sig { returns(Integer) }
              attr_accessor :max_tokens

              # Input messages.
              #
              # Our models are trained to operate on alternating `user` and `assistant`
              # conversational turns. When creating a new `Message`, you specify the prior
              # conversational turns with the `messages` parameter, and the model then generates
              # the next `Message` in the conversation. Consecutive `user` or `assistant` turns
              # in your request will be combined into a single turn.
              #
              # Each input message must be an object with a `role` and `content`. You can
              # specify a single `user`-role message, or you can include multiple `user` and
              # `assistant` messages.
              #
              # If the final message uses the `assistant` role, the response content will
              # continue immediately from the content in that message. This can be used to
              # constrain part of the model's response. This is called prefill. On models that
              # don't support prefill, creating a message that ends with a partial `assistant`
              # response returns a 400 error. See
              # [Prefill not supported](https://platform.claude.com/docs/en/api/errors#prefill-not-supported).
              #
              # Example with a single `user` message:
              #
              # ```json
              # [{ "role": "user", "content": "Hello, Claude" }]
              # ```
              #
              # Example with multiple conversational turns:
              #
              # ```json
              # [
              #   { "role": "user", "content": "Hello there." },
              #   { "role": "assistant", "content": "Hi, I'm Claude. How can I help you?" },
              #   { "role": "user", "content": "Can you explain LLMs in plain English?" }
              # ]
              # ```
              #
              # Example with a partially-filled response from Claude, for models that support
              # prefill:
              #
              # ```json
              # [
              #   {
              #     "role": "user",
              #     "content": "What's the Greek name for Sun? (A) Sol (B) Helios (C) Sun"
              #   },
              #   { "role": "assistant", "content": "The best answer is (" }
              # ]
              # ```
              #
              # Each input message `content` may be either a single `string` or an array of
              # content blocks, where each block has a specific `type`. Using a `string` for
              # `content` is shorthand for an array of one content block of type `"text"`. The
              # following input messages are equivalent:
              #
              # ```json
              # { "role": "user", "content": "Hello, Claude" }
              # ```
              #
              # ```json
              # { "role": "user", "content": [{ "type": "text", "text": "Hello, Claude" }] }
              # ```
              #
              # See
              # [input examples](https://platform.claude.com/docs/en/build-with-claude/working-with-messages).
              #
              # Note that if you want to include a
              # [system prompt](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices#give-claude-a-role),
              # you can use the top-level `system` parameter.
              #
              # There is a limit of 100,000 messages in a single request.
              sig do
                returns(
                  T::Array[
                    T.any(
                      Anthropic::Beta::BetaUserMessageParam,
                      Anthropic::Beta::BetaAssistantMessageParam,
                      Anthropic::Beta::BetaSystemMessageParam
                    )
                  ]
                )
              end
              attr_accessor :messages

              # The model that will complete your prompt.
              #
              # See [models](https://docs.anthropic.com/en/docs/models-overview) for additional
              # details and options.
              sig { returns(T.any(Anthropic::Model::OrSymbol, String)) }
              attr_accessor :model

              # Declares which organization is billed for this request.
              # `{"type": "billing_policy", "bill_to": "user_profile"}` bills the customer
              # behind the user profile named in the `anthropic-user-profile-id` header, instead
              # of your organization. If that customer has not linked an Anthropic organization
              # to the profile, or has not allowed your organization to bill it, the request is
              # rejected rather than billed to you. Omit the field, or send `"bill_to": "self"`
              # (the default), to be billed as usual.
              #
              # Message Batches does not currently support billing the customer behind a user
              # profile. In a batch, omit the field or send `"bill_to": "self"`. A request in a
              # batch that sets `"bill_to": "user_profile"` gets an `errored` result with an
              # `invalid_request_error`, nobody is billed for it, and the batch's other requests
              # run as usual.
              sig { returns(T.nilable(Anthropic::Beta::BetaBillingPolicy)) }
              attr_reader :billing_policy

              sig do
                params(
                  billing_policy:
                    T.nilable(Anthropic::Beta::BetaBillingPolicy::OrHash)
                ).void
              end
              attr_writer :billing_policy

              # Top-level cache control automatically applies a cache_control marker to the last
              # cacheable block in the request.
              sig do
                returns(T.nilable(Anthropic::Beta::BetaCacheControlEphemeral))
              end
              attr_reader :cache_control

              sig do
                params(
                  cache_control:
                    T.nilable(
                      Anthropic::Beta::BetaCacheControlEphemeral::OrHash
                    )
                ).void
              end
              attr_writer :cache_control

              # Compaction configuration.
              #
              # When set on `POST /v1/messages`, the request is a compaction request: the
              # conversation in `messages` is summarized and the response holds only the
              # resulting `compaction` block (`stop_reason` `"compaction"`), which later
              # requests send first in `messages` in place of the messages it summarizes.
              # `POST /v1/messages/count_tokens` accepts this parameter and ignores it: the
              # count it returns is for the conversation in `messages` as sent. Cannot be
              # combined with `context_management`.
              sig { returns(T.nilable(Anthropic::Beta::BetaCompactionConfig)) }
              attr_reader :compaction

              sig do
                params(
                  compaction:
                    T.nilable(Anthropic::Beta::BetaCompactionConfig::OrHash)
                ).void
              end
              attr_writer :compaction

              # Container identifier for reuse across requests.
              sig do
                returns(
                  T.nilable(T.any(Anthropic::Beta::BetaContainerParams, String))
                )
              end
              attr_accessor :container

              # Context management configuration.
              #
              # This allows you to control how Claude manages context across multiple requests,
              # such as whether to clear function results or not.
              sig do
                returns(T.nilable(Anthropic::Beta::BetaContextManagementConfig))
              end
              attr_reader :context_management

              sig do
                params(
                  context_management:
                    T.nilable(
                      Anthropic::Beta::BetaContextManagementConfig::OrHash
                    )
                ).void
              end
              attr_writer :context_management

              # Request-level diagnostics. Supply `previous_message_id` to have the response
              # include `diagnostics.cache_miss_reason` explaining any prompt-cache divergence
              # from that prior request.
              sig { returns(T.nilable(Anthropic::Beta::BetaDiagnosticsParam)) }
              attr_reader :diagnostics

              sig do
                params(
                  diagnostics:
                    T.nilable(Anthropic::Beta::BetaDiagnosticsParam::OrHash)
                ).void
              end
              attr_writer :diagnostics

              # The `fallback_credit_token` from a prior refusal's `stop_details`.
              #
              # When a preceding request was refused and returned a `fallback_credit_token`,
              # pass that code here on the retry to have the retry's cache-creation tokens for
              # the prefix that was warm on the refused model billed at the cache-read rate.
              # Must be redeemed by the same organization and workspace, with the same request
              # body (optionally extended by one appended `assistant` message whose content is
              # the partial text — with any trailing whitespace stripped from the final text
              # block — and paired server-tool blocks streamed before the refusal; the
              # appended-assistant form is not available for requests with `output_format` set
              # or forced `tool_choice`), on an eligible fallback model, on the same platform,
              # and within 5 minutes of the refusal; a mismatch is a 400. A token minted
              # mid-server-tool-loop whose partial content was continuable may only be redeemed
              # with the appended-assistant form — if an exact-body retry is rejected with a 400
              # saying the token must be redeemed by continuing the partial response, retry with
              # the appended-assistant form instead.
              #
              # When the appended-assistant form is used on a model that otherwise disallows
              # assistant-turn prefill, this token also authorizes that one prefill.
              sig do
                returns(
                  T.nilable(
                    T.any(Anthropic::Beta::BetaFallbackCreditTokenParam, String)
                  )
                )
              end
              attr_accessor :fallback_credit_token

              # Opt-in server-side retry on one or more substitute models when the requested
              # model declines for policy reasons. Tried in order: if the first entry also
              # declines, the second is tried, and so on. Some models don't support fallbacks;
              # on those models, a list of fallback models returns a 400 error. See
              # [Server-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback#server-side-fallback).
              # The string "default" requests the requested model's server-defined default
              # fallback configuration. On a model that doesn't support fallbacks, the request
              # runs on the requested model alone, so a declined request stays declined.
              sig do
                returns(
                  T.nilable(
                    T.any(Symbol, T::Array[Anthropic::Beta::BetaFallbackParam])
                  )
                )
              end
              attr_accessor :fallbacks

              # Specifies the geographic region for inference processing. If not specified, the
              # workspace's `default_inference_geo` is used.
              sig { returns(T.nilable(String)) }
              attr_accessor :inference_geo

              # MCP servers to be utilized in this request
              sig do
                returns(
                  T.nilable(
                    T::Array[Anthropic::Beta::BetaRequestMCPServerURLDefinition]
                  )
                )
              end
              attr_reader :mcp_servers

              sig do
                params(
                  mcp_servers:
                    T::Array[
                      Anthropic::Beta::BetaRequestMCPServerURLDefinition::OrHash
                    ]
                ).void
              end
              attr_writer :mcp_servers

              # An object describing metadata about the request.
              sig { returns(T.nilable(Anthropic::Beta::BetaMetadata)) }
              attr_reader :metadata

              sig do
                params(metadata: Anthropic::Beta::BetaMetadata::OrHash).void
              end
              attr_writer :metadata

              # Configuration options for the model's output, such as the output format.
              sig { returns(T.nilable(Anthropic::Beta::BetaOutputConfig)) }
              attr_reader :output_config

              sig do
                params(
                  output_config: Anthropic::Beta::BetaOutputConfig::OrHash
                ).void
              end
              attr_writer :output_config

              # @deprecated Use `output_config.format` instead. This parameter will be removed in a future
              # release.
              #
              # A schema to specify Claude's output format in responses. `output_config.format`
              # replaces this parameter. See
              # [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs)
              sig { returns(T.nilable(Anthropic::Beta::BetaJSONOutputFormat)) }
              attr_reader :output_format

              sig do
                params(
                  output_format:
                    T.nilable(Anthropic::Beta::BetaJSONOutputFormat::OrHash)
                ).void
              end
              attr_writer :output_format

              # With `{"type": "enabled"}`, a response that stops at `max_tokens`, the server
              # timeout, `pause_turn` or a refusal leaves any incomplete block out of `content`,
              # and `stop_details.resumption` says whether a token continues the turn. After a
              # refusal, the token is for another model. `{"type": "disabled"}`, the default,
              # returns no token.
              sig do
                returns(
                  T.nilable(
                    T.any(
                      Anthropic::Beta::BetaResumptionEnabled,
                      Anthropic::Beta::BetaResumptionDisabled
                    )
                  )
                )
              end
              attr_accessor :resumption

              # How many minutes the server works on the request: an integer from 15 to 60. The
              # default is 60. The value is an upper bound and is not precise. A request that is
              # still running at the timeout ends in a `timeout_error`. With `resumption`
              # enabled, it ends with `stop_reason: "server_timeout"` instead, unless it has no
              # new output or the server cannot stop it cleanly. A client that enables
              # `resumption` can set its own timeout to the same value.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :server_timeout_minutes

              # Determines whether to use priority capacity (if available) or standard capacity
              # for this request.
              #
              # Anthropic offers different levels of service for your API requests. See
              # [service-tiers](https://platform.claude.com/docs/en/api/service-tiers) for
              # details.
              sig do
                returns(
                  T.nilable(
                    Anthropic::Beta::Messages::BatchCreateParams::Request::Params::ServiceTier::OrSymbol
                  )
                )
              end
              attr_reader :service_tier

              sig do
                params(
                  service_tier:
                    Anthropic::Beta::Messages::BatchCreateParams::Request::Params::ServiceTier::OrSymbol
                ).void
              end
              attr_writer :service_tier

              # The inference speed mode for this request. `"fast"` enables high
              # output-tokens-per-second inference.
              #
              # Some models require the `fast-mode-2026-02-01` beta header when `speed` is
              # `"fast"`. See
              # [fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode) for
              # which models.
              sig do
                returns(
                  T.nilable(
                    Anthropic::Beta::Messages::BatchCreateParams::Request::Params::Speed::OrSymbol
                  )
                )
              end
              attr_accessor :speed

              # Custom text sequences that will cause the model to stop generating.
              #
              # Our models will normally stop when they have naturally completed their turn,
              # which will result in a response `stop_reason` of `"end_turn"`.
              #
              # If you want the model to stop generating when it encounters custom strings of
              # text, you can use the `stop_sequences` parameter. If the model encounters one of
              # the custom sequences, the response `stop_reason` value will be `"stop_sequence"`
              # and the response `stop_sequence` value will contain the matched stop sequence.
              sig { returns(T.nilable(T::Array[String])) }
              attr_reader :stop_sequences

              sig { params(stop_sequences: T::Array[String]).void }
              attr_writer :stop_sequences

              # Whether to incrementally stream the response using server-sent events. When
              # `true`, SDKs return a raw event stream.
              #
              # In the TypeScript, Python and Ruby SDKs, the recommended way to stream is
              # `messages.stream()`. It sets `stream` for you and accumulates the events into
              # the final message. See
              # [Streaming with SDKs](https://platform.claude.com/docs/en/build-with-claude/streaming#streaming-with-sdks)
              # for an example in each language.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :stream

              sig { params(stream: T::Boolean).void }
              attr_writer :stream

              # System prompt.
              #
              # A system prompt is a way of providing context and instructions to Claude, such
              # as specifying a particular goal or role. See our
              # [guide to system prompts](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices#give-claude-a-role).
              sig do
                returns(
                  T.nilable(
                    Anthropic::Beta::Messages::BatchCreateParams::Request::Params::System::Variants
                  )
                )
              end
              attr_reader :system_

              sig do
                params(
                  system_:
                    Anthropic::Beta::Messages::BatchCreateParams::Request::Params::System::Variants
                ).void
              end
              attr_writer :system_

              # Configuration for Claude's thinking.
              #
              # With `{"type": "adaptive"}`, Claude decides when and how much to think. With
              # `{"type": "enabled"}` (manual extended thinking), you set a `budget_tokens` of
              # at least 1,024. Thinking tokens count toward your `max_tokens` limit.
              #
              # Which `type` values are accepted, and what happens when you omit `thinking`,
              # depend on the model. See
              # [thinking](https://platform.claude.com/docs/en/build-with-claude/thinking#configuring-thinking)
              # for each model's behavior.
              sig do
                returns(
                  T.nilable(
                    T.any(
                      Anthropic::Beta::BetaThinkingConfigEnabled,
                      Anthropic::Beta::BetaThinkingConfigDisabled,
                      Anthropic::Beta::BetaThinkingConfigBetweenTools,
                      Anthropic::Beta::BetaThinkingConfigAdaptive
                    )
                  )
                )
              end
              attr_reader :thinking

              sig do
                params(
                  thinking:
                    T.any(
                      Anthropic::Beta::BetaThinkingConfigEnabled::OrHash,
                      Anthropic::Beta::BetaThinkingConfigDisabled::OrHash,
                      Anthropic::Beta::BetaThinkingConfigBetweenTools::OrHash,
                      Anthropic::Beta::BetaThinkingConfigAdaptive::OrHash
                    )
                ).void
              end
              attr_writer :thinking

              # Server-held conversation state (a Thread). `{"type": "create"}` asks the server
              # to hold this conversation's state under the response's `id`;
              # `{"type": "continue", "previous_message_id": ...}` resumes from a previous
              # response so only the new turn's messages are sent. The response shape is
              # unchanged.
              sig do
                returns(
                  T.nilable(
                    T.any(
                      Anthropic::Beta::BetaThreadCreateParams,
                      Anthropic::Beta::BetaThreadContinueParams
                    )
                  )
                )
              end
              attr_accessor :thread

              # How the model should use the provided tools. The model can use a specific tool,
              # any available tool, decide by itself, or not use tools at all.
              sig do
                returns(
                  T.nilable(
                    T.any(
                      Anthropic::Beta::BetaToolChoiceAuto,
                      Anthropic::Beta::BetaToolChoiceAny,
                      Anthropic::Beta::BetaToolChoiceTool,
                      Anthropic::Beta::BetaToolChoiceNone
                    )
                  )
                )
              end
              attr_reader :tool_choice

              sig do
                params(
                  tool_choice:
                    T.any(
                      Anthropic::Beta::BetaToolChoiceAuto::OrHash,
                      Anthropic::Beta::BetaToolChoiceAny::OrHash,
                      Anthropic::Beta::BetaToolChoiceTool::OrHash,
                      Anthropic::Beta::BetaToolChoiceNone::OrHash
                    )
                ).void
              end
              attr_writer :tool_choice

              # Definitions of tools that the model may use.
              #
              # If you include `tools` in your API request, the model may return `tool_use`
              # content blocks that represent the model's use of those tools. You can then run
              # those tools using the tool input generated by the model and then optionally
              # return results back to the model using `tool_result` content blocks.
              #
              # There are two types of tools: **client tools** and **server tools**. The
              # behavior described below applies to client tools. For
              # [server tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/server-tools),
              # see their individual documentation as each has its own behavior (e.g., the
              # [web search tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-search-tool)).
              #
              # Each tool definition includes:
              #
              # - `name`: Name of the tool.
              # - `description`: Optional, but strongly-recommended description of the tool.
              # - `input_schema`: [JSON schema](https://json-schema.org/draft/2020-12) for the
              #   tool `input` shape that the model will produce in `tool_use` output content
              #   blocks.
              #
              # For example, if you defined `tools` as:
              #
              # ```json
              # [
              #   {
              #     "name": "get_stock_price",
              #     "description": "Get the current stock price for a given ticker symbol.",
              #     "input_schema": {
              #       "type": "object",
              #       "properties": {
              #         "ticker": {
              #           "type": "string",
              #           "description": "The stock ticker symbol, e.g. AAPL for Apple Inc."
              #         }
              #       },
              #       "required": ["ticker"]
              #     }
              #   }
              # ]
              # ```
              #
              # And then asked the model "What's the S&P 500 at today?", the model might produce
              # `tool_use` content blocks in the response like this:
              #
              # ```json
              # [
              #   {
              #     "type": "tool_use",
              #     "id": "toolu_01D7FLrfh4GYq7yT1ULFeyMV",
              #     "name": "get_stock_price",
              #     "input": { "ticker": "^GSPC" }
              #   }
              # ]
              # ```
              #
              # You might then run your `get_stock_price` tool with `{"ticker": "^GSPC"}` as an
              # input, and return the following back to the model in a subsequent `user`
              # message:
              #
              # ```json
              # [
              #   {
              #     "type": "tool_result",
              #     "tool_use_id": "toolu_01D7FLrfh4GYq7yT1ULFeyMV",
              #     "content": "259.75 USD"
              #   }
              # ]
              # ```
              #
              # Tools can be used for workflows that include running client-side tools and
              # functions, or more generally whenever you want the model to produce a particular
              # JSON structure of output.
              #
              # See our
              # [guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/overview)
              # for more details.
              sig do
                returns(
                  T.nilable(
                    T::Array[
                      T.any(
                        Anthropic::Beta::BetaTool,
                        Anthropic::Beta::BetaToolBash20241022,
                        Anthropic::Beta::BetaToolBash20250124,
                        Anthropic::Beta::BetaCodeExecutionTool20250522,
                        Anthropic::Beta::BetaCodeExecutionTool20250825,
                        Anthropic::Beta::BetaCodeExecutionTool20260120,
                        Anthropic::Beta::BetaCodeExecutionTool20260521,
                        Anthropic::Beta::BetaBrowserToolset20260801,
                        Anthropic::Beta::BetaToolComputerUse20241022,
                        Anthropic::Beta::BetaMemoryTool20250818,
                        Anthropic::Beta::BetaToolComputerUse20250124,
                        Anthropic::Beta::BetaToolTextEditor20241022,
                        Anthropic::Beta::BetaToolComputerUse20251124,
                        Anthropic::Beta::BetaComputerToolset20260801,
                        Anthropic::Beta::BetaToolTextEditor20250124,
                        Anthropic::Beta::BetaToolTextEditor20250429,
                        Anthropic::Beta::BetaToolTextEditor20250728,
                        Anthropic::Beta::BetaWebSearchTool20250305,
                        Anthropic::Beta::BetaWebFetchTool20250910,
                        Anthropic::Beta::BetaWebSearchTool20260209,
                        Anthropic::Beta::BetaWebFetchTool20260209,
                        Anthropic::Beta::BetaWebFetchTool20260309,
                        Anthropic::Beta::BetaWebSearchTool20260318,
                        Anthropic::Beta::BetaWebFetchTool20260318,
                        Anthropic::Beta::BetaAdvisorTool20260301,
                        Anthropic::Beta::BetaToolSearchToolBm25_20251119,
                        Anthropic::Beta::BetaToolSearchToolRegex20251119,
                        Anthropic::Beta::BetaMCPToolset,
                        Anthropic::Beta::BetaWaitTool20261101
                      )
                    ]
                  )
                )
              end
              attr_reader :tools

              sig do
                params(
                  tools:
                    T::Array[
                      T.any(
                        Anthropic::Beta::BetaTool::OrHash,
                        Anthropic::Beta::BetaToolBash20241022::OrHash,
                        Anthropic::Beta::BetaToolBash20250124::OrHash,
                        Anthropic::Beta::BetaCodeExecutionTool20250522::OrHash,
                        Anthropic::Beta::BetaCodeExecutionTool20250825::OrHash,
                        Anthropic::Beta::BetaCodeExecutionTool20260120::OrHash,
                        Anthropic::Beta::BetaCodeExecutionTool20260521::OrHash,
                        Anthropic::Beta::BetaBrowserToolset20260801::OrHash,
                        Anthropic::Beta::BetaToolComputerUse20241022::OrHash,
                        Anthropic::Beta::BetaMemoryTool20250818::OrHash,
                        Anthropic::Beta::BetaToolComputerUse20250124::OrHash,
                        Anthropic::Beta::BetaToolTextEditor20241022::OrHash,
                        Anthropic::Beta::BetaToolComputerUse20251124::OrHash,
                        Anthropic::Beta::BetaComputerToolset20260801::OrHash,
                        Anthropic::Beta::BetaToolTextEditor20250124::OrHash,
                        Anthropic::Beta::BetaToolTextEditor20250429::OrHash,
                        Anthropic::Beta::BetaToolTextEditor20250728::OrHash,
                        Anthropic::Beta::BetaWebSearchTool20250305::OrHash,
                        Anthropic::Beta::BetaWebFetchTool20250910::OrHash,
                        Anthropic::Beta::BetaWebSearchTool20260209::OrHash,
                        Anthropic::Beta::BetaWebFetchTool20260209::OrHash,
                        Anthropic::Beta::BetaWebFetchTool20260309::OrHash,
                        Anthropic::Beta::BetaWebSearchTool20260318::OrHash,
                        Anthropic::Beta::BetaWebFetchTool20260318::OrHash,
                        Anthropic::Beta::BetaAdvisorTool20260301::OrHash,
                        Anthropic::Beta::BetaToolSearchToolBm25_20251119::OrHash,
                        Anthropic::Beta::BetaToolSearchToolRegex20251119::OrHash,
                        Anthropic::Beta::BetaMCPToolset::OrHash,
                        Anthropic::Beta::BetaWaitTool20261101::OrHash
                      )
                    ]
                ).void
              end
              attr_writer :tools

              # Messages API creation parameters for the individual request.
              #
              # See the
              # [Messages API reference](https://platform.claude.com/docs/en/api/messages) for
              # full documentation on available parameters.
              sig do
                params(
                  max_tokens: Integer,
                  messages:
                    T::Array[
                      T.any(
                        Anthropic::Beta::BetaUserMessageParam::OrHash,
                        Anthropic::Beta::BetaAssistantMessageParam::OrHash,
                        Anthropic::Beta::BetaSystemMessageParam::OrHash
                      )
                    ],
                  model: T.any(Anthropic::Model::OrSymbol, String),
                  billing_policy:
                    T.nilable(Anthropic::Beta::BetaBillingPolicy::OrHash),
                  cache_control:
                    T.nilable(
                      Anthropic::Beta::BetaCacheControlEphemeral::OrHash
                    ),
                  compaction:
                    T.nilable(Anthropic::Beta::BetaCompactionConfig::OrHash),
                  container:
                    T.nilable(
                      T.any(
                        Anthropic::Beta::BetaContainerParams::OrHash,
                        String
                      )
                    ),
                  context_management:
                    T.nilable(
                      Anthropic::Beta::BetaContextManagementConfig::OrHash
                    ),
                  diagnostics:
                    T.nilable(Anthropic::Beta::BetaDiagnosticsParam::OrHash),
                  fallback_credit_token:
                    T.nilable(
                      T.any(
                        Anthropic::Beta::BetaFallbackCreditTokenParam::OrHash,
                        String
                      )
                    ),
                  fallbacks:
                    T.nilable(
                      T.any(
                        Symbol,
                        T::Array[Anthropic::Beta::BetaFallbackParam::OrHash]
                      )
                    ),
                  inference_geo: T.nilable(String),
                  mcp_servers:
                    T::Array[
                      Anthropic::Beta::BetaRequestMCPServerURLDefinition::OrHash
                    ],
                  metadata: Anthropic::Beta::BetaMetadata::OrHash,
                  output_config: Anthropic::Beta::BetaOutputConfig::OrHash,
                  output_format:
                    T.nilable(Anthropic::Beta::BetaJSONOutputFormat::OrHash),
                  resumption:
                    T.nilable(
                      T.any(
                        Anthropic::Beta::BetaResumptionEnabled::OrHash,
                        Anthropic::Beta::BetaResumptionDisabled::OrHash
                      )
                    ),
                  server_timeout_minutes: T.nilable(Integer),
                  service_tier:
                    Anthropic::Beta::Messages::BatchCreateParams::Request::Params::ServiceTier::OrSymbol,
                  speed:
                    T.nilable(
                      Anthropic::Beta::Messages::BatchCreateParams::Request::Params::Speed::OrSymbol
                    ),
                  stop_sequences: T::Array[String],
                  stream: T::Boolean,
                  system_:
                    Anthropic::Beta::Messages::BatchCreateParams::Request::Params::System::Variants,
                  thinking:
                    T.any(
                      Anthropic::Beta::BetaThinkingConfigEnabled::OrHash,
                      Anthropic::Beta::BetaThinkingConfigDisabled::OrHash,
                      Anthropic::Beta::BetaThinkingConfigBetweenTools::OrHash,
                      Anthropic::Beta::BetaThinkingConfigAdaptive::OrHash
                    ),
                  thread:
                    T.nilable(
                      T.any(
                        Anthropic::Beta::BetaThreadCreateParams::OrHash,
                        Anthropic::Beta::BetaThreadContinueParams::OrHash
                      )
                    ),
                  tool_choice:
                    T.any(
                      Anthropic::Beta::BetaToolChoiceAuto::OrHash,
                      Anthropic::Beta::BetaToolChoiceAny::OrHash,
                      Anthropic::Beta::BetaToolChoiceTool::OrHash,
                      Anthropic::Beta::BetaToolChoiceNone::OrHash
                    ),
                  tools:
                    T::Array[
                      T.any(
                        Anthropic::Beta::BetaTool::OrHash,
                        Anthropic::Beta::BetaToolBash20241022::OrHash,
                        Anthropic::Beta::BetaToolBash20250124::OrHash,
                        Anthropic::Beta::BetaCodeExecutionTool20250522::OrHash,
                        Anthropic::Beta::BetaCodeExecutionTool20250825::OrHash,
                        Anthropic::Beta::BetaCodeExecutionTool20260120::OrHash,
                        Anthropic::Beta::BetaCodeExecutionTool20260521::OrHash,
                        Anthropic::Beta::BetaBrowserToolset20260801::OrHash,
                        Anthropic::Beta::BetaToolComputerUse20241022::OrHash,
                        Anthropic::Beta::BetaMemoryTool20250818::OrHash,
                        Anthropic::Beta::BetaToolComputerUse20250124::OrHash,
                        Anthropic::Beta::BetaToolTextEditor20241022::OrHash,
                        Anthropic::Beta::BetaToolComputerUse20251124::OrHash,
                        Anthropic::Beta::BetaComputerToolset20260801::OrHash,
                        Anthropic::Beta::BetaToolTextEditor20250124::OrHash,
                        Anthropic::Beta::BetaToolTextEditor20250429::OrHash,
                        Anthropic::Beta::BetaToolTextEditor20250728::OrHash,
                        Anthropic::Beta::BetaWebSearchTool20250305::OrHash,
                        Anthropic::Beta::BetaWebFetchTool20250910::OrHash,
                        Anthropic::Beta::BetaWebSearchTool20260209::OrHash,
                        Anthropic::Beta::BetaWebFetchTool20260209::OrHash,
                        Anthropic::Beta::BetaWebFetchTool20260309::OrHash,
                        Anthropic::Beta::BetaWebSearchTool20260318::OrHash,
                        Anthropic::Beta::BetaWebFetchTool20260318::OrHash,
                        Anthropic::Beta::BetaAdvisorTool20260301::OrHash,
                        Anthropic::Beta::BetaToolSearchToolBm25_20251119::OrHash,
                        Anthropic::Beta::BetaToolSearchToolRegex20251119::OrHash,
                        Anthropic::Beta::BetaMCPToolset::OrHash,
                        Anthropic::Beta::BetaWaitTool20261101::OrHash
                      )
                    ]
                ).returns(T.attached_class)
              end
              def self.new(
                # The maximum number of tokens to generate before stopping.
                #
                # Note that our models may stop _before_ reaching this maximum. The limit applies
                # to each call to the requested model. A request that uses server tools can call
                # the model more than once, so `usage.output_tokens` can exceed `max_tokens`.
                #
                # Set to `0` to populate the
                # [prompt cache](https://platform.claude.com/docs/en/build-with-claude/prompt-caching#pre-warming-the-cache)
                # without generating a response.
                #
                # Different models have different maximum values for this parameter. See
                # [models](https://platform.claude.com/docs/en/about-claude/models/overview) for
                # details.
                max_tokens:,
                # Input messages.
                #
                # Our models are trained to operate on alternating `user` and `assistant`
                # conversational turns. When creating a new `Message`, you specify the prior
                # conversational turns with the `messages` parameter, and the model then generates
                # the next `Message` in the conversation. Consecutive `user` or `assistant` turns
                # in your request will be combined into a single turn.
                #
                # Each input message must be an object with a `role` and `content`. You can
                # specify a single `user`-role message, or you can include multiple `user` and
                # `assistant` messages.
                #
                # If the final message uses the `assistant` role, the response content will
                # continue immediately from the content in that message. This can be used to
                # constrain part of the model's response. This is called prefill. On models that
                # don't support prefill, creating a message that ends with a partial `assistant`
                # response returns a 400 error. See
                # [Prefill not supported](https://platform.claude.com/docs/en/api/errors#prefill-not-supported).
                #
                # Example with a single `user` message:
                #
                # ```json
                # [{ "role": "user", "content": "Hello, Claude" }]
                # ```
                #
                # Example with multiple conversational turns:
                #
                # ```json
                # [
                #   { "role": "user", "content": "Hello there." },
                #   { "role": "assistant", "content": "Hi, I'm Claude. How can I help you?" },
                #   { "role": "user", "content": "Can you explain LLMs in plain English?" }
                # ]
                # ```
                #
                # Example with a partially-filled response from Claude, for models that support
                # prefill:
                #
                # ```json
                # [
                #   {
                #     "role": "user",
                #     "content": "What's the Greek name for Sun? (A) Sol (B) Helios (C) Sun"
                #   },
                #   { "role": "assistant", "content": "The best answer is (" }
                # ]
                # ```
                #
                # Each input message `content` may be either a single `string` or an array of
                # content blocks, where each block has a specific `type`. Using a `string` for
                # `content` is shorthand for an array of one content block of type `"text"`. The
                # following input messages are equivalent:
                #
                # ```json
                # { "role": "user", "content": "Hello, Claude" }
                # ```
                #
                # ```json
                # { "role": "user", "content": [{ "type": "text", "text": "Hello, Claude" }] }
                # ```
                #
                # See
                # [input examples](https://platform.claude.com/docs/en/build-with-claude/working-with-messages).
                #
                # Note that if you want to include a
                # [system prompt](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices#give-claude-a-role),
                # you can use the top-level `system` parameter.
                #
                # There is a limit of 100,000 messages in a single request.
                messages:,
                # The model that will complete your prompt.
                #
                # See [models](https://docs.anthropic.com/en/docs/models-overview) for additional
                # details and options.
                model:,
                # Declares which organization is billed for this request.
                # `{"type": "billing_policy", "bill_to": "user_profile"}` bills the customer
                # behind the user profile named in the `anthropic-user-profile-id` header, instead
                # of your organization. If that customer has not linked an Anthropic organization
                # to the profile, or has not allowed your organization to bill it, the request is
                # rejected rather than billed to you. Omit the field, or send `"bill_to": "self"`
                # (the default), to be billed as usual.
                #
                # Message Batches does not currently support billing the customer behind a user
                # profile. In a batch, omit the field or send `"bill_to": "self"`. A request in a
                # batch that sets `"bill_to": "user_profile"` gets an `errored` result with an
                # `invalid_request_error`, nobody is billed for it, and the batch's other requests
                # run as usual.
                billing_policy: nil,
                # Top-level cache control automatically applies a cache_control marker to the last
                # cacheable block in the request.
                cache_control: nil,
                # Compaction configuration.
                #
                # When set on `POST /v1/messages`, the request is a compaction request: the
                # conversation in `messages` is summarized and the response holds only the
                # resulting `compaction` block (`stop_reason` `"compaction"`), which later
                # requests send first in `messages` in place of the messages it summarizes.
                # `POST /v1/messages/count_tokens` accepts this parameter and ignores it: the
                # count it returns is for the conversation in `messages` as sent. Cannot be
                # combined with `context_management`.
                compaction: nil,
                # Container identifier for reuse across requests.
                container: nil,
                # Context management configuration.
                #
                # This allows you to control how Claude manages context across multiple requests,
                # such as whether to clear function results or not.
                context_management: nil,
                # Request-level diagnostics. Supply `previous_message_id` to have the response
                # include `diagnostics.cache_miss_reason` explaining any prompt-cache divergence
                # from that prior request.
                diagnostics: nil,
                # The `fallback_credit_token` from a prior refusal's `stop_details`.
                #
                # When a preceding request was refused and returned a `fallback_credit_token`,
                # pass that code here on the retry to have the retry's cache-creation tokens for
                # the prefix that was warm on the refused model billed at the cache-read rate.
                # Must be redeemed by the same organization and workspace, with the same request
                # body (optionally extended by one appended `assistant` message whose content is
                # the partial text — with any trailing whitespace stripped from the final text
                # block — and paired server-tool blocks streamed before the refusal; the
                # appended-assistant form is not available for requests with `output_format` set
                # or forced `tool_choice`), on an eligible fallback model, on the same platform,
                # and within 5 minutes of the refusal; a mismatch is a 400. A token minted
                # mid-server-tool-loop whose partial content was continuable may only be redeemed
                # with the appended-assistant form — if an exact-body retry is rejected with a 400
                # saying the token must be redeemed by continuing the partial response, retry with
                # the appended-assistant form instead.
                #
                # When the appended-assistant form is used on a model that otherwise disallows
                # assistant-turn prefill, this token also authorizes that one prefill.
                fallback_credit_token: nil,
                # Opt-in server-side retry on one or more substitute models when the requested
                # model declines for policy reasons. Tried in order: if the first entry also
                # declines, the second is tried, and so on. Some models don't support fallbacks;
                # on those models, a list of fallback models returns a 400 error. See
                # [Server-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback#server-side-fallback).
                # The string "default" requests the requested model's server-defined default
                # fallback configuration. On a model that doesn't support fallbacks, the request
                # runs on the requested model alone, so a declined request stays declined.
                fallbacks: nil,
                # Specifies the geographic region for inference processing. If not specified, the
                # workspace's `default_inference_geo` is used.
                inference_geo: nil,
                # MCP servers to be utilized in this request
                mcp_servers: nil,
                # An object describing metadata about the request.
                metadata: nil,
                # Configuration options for the model's output, such as the output format.
                output_config: nil,
                # A schema to specify Claude's output format in responses. `output_config.format`
                # replaces this parameter. See
                # [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs)
                output_format: nil,
                # With `{"type": "enabled"}`, a response that stops at `max_tokens`, the server
                # timeout, `pause_turn` or a refusal leaves any incomplete block out of `content`,
                # and `stop_details.resumption` says whether a token continues the turn. After a
                # refusal, the token is for another model. `{"type": "disabled"}`, the default,
                # returns no token.
                resumption: nil,
                # How many minutes the server works on the request: an integer from 15 to 60. The
                # default is 60. The value is an upper bound and is not precise. A request that is
                # still running at the timeout ends in a `timeout_error`. With `resumption`
                # enabled, it ends with `stop_reason: "server_timeout"` instead, unless it has no
                # new output or the server cannot stop it cleanly. A client that enables
                # `resumption` can set its own timeout to the same value.
                server_timeout_minutes: nil,
                # Determines whether to use priority capacity (if available) or standard capacity
                # for this request.
                #
                # Anthropic offers different levels of service for your API requests. See
                # [service-tiers](https://platform.claude.com/docs/en/api/service-tiers) for
                # details.
                service_tier: nil,
                # The inference speed mode for this request. `"fast"` enables high
                # output-tokens-per-second inference.
                #
                # Some models require the `fast-mode-2026-02-01` beta header when `speed` is
                # `"fast"`. See
                # [fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode) for
                # which models.
                speed: nil,
                # Custom text sequences that will cause the model to stop generating.
                #
                # Our models will normally stop when they have naturally completed their turn,
                # which will result in a response `stop_reason` of `"end_turn"`.
                #
                # If you want the model to stop generating when it encounters custom strings of
                # text, you can use the `stop_sequences` parameter. If the model encounters one of
                # the custom sequences, the response `stop_reason` value will be `"stop_sequence"`
                # and the response `stop_sequence` value will contain the matched stop sequence.
                stop_sequences: nil,
                # Whether to incrementally stream the response using server-sent events. When
                # `true`, SDKs return a raw event stream.
                #
                # In the TypeScript, Python and Ruby SDKs, the recommended way to stream is
                # `messages.stream()`. It sets `stream` for you and accumulates the events into
                # the final message. See
                # [Streaming with SDKs](https://platform.claude.com/docs/en/build-with-claude/streaming#streaming-with-sdks)
                # for an example in each language.
                stream: nil,
                # System prompt.
                #
                # A system prompt is a way of providing context and instructions to Claude, such
                # as specifying a particular goal or role. See our
                # [guide to system prompts](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices#give-claude-a-role).
                system_: nil,
                # Configuration for Claude's thinking.
                #
                # With `{"type": "adaptive"}`, Claude decides when and how much to think. With
                # `{"type": "enabled"}` (manual extended thinking), you set a `budget_tokens` of
                # at least 1,024. Thinking tokens count toward your `max_tokens` limit.
                #
                # Which `type` values are accepted, and what happens when you omit `thinking`,
                # depend on the model. See
                # [thinking](https://platform.claude.com/docs/en/build-with-claude/thinking#configuring-thinking)
                # for each model's behavior.
                thinking: nil,
                # Server-held conversation state (a Thread). `{"type": "create"}` asks the server
                # to hold this conversation's state under the response's `id`;
                # `{"type": "continue", "previous_message_id": ...}` resumes from a previous
                # response so only the new turn's messages are sent. The response shape is
                # unchanged.
                thread: nil,
                # How the model should use the provided tools. The model can use a specific tool,
                # any available tool, decide by itself, or not use tools at all.
                tool_choice: nil,
                # Definitions of tools that the model may use.
                #
                # If you include `tools` in your API request, the model may return `tool_use`
                # content blocks that represent the model's use of those tools. You can then run
                # those tools using the tool input generated by the model and then optionally
                # return results back to the model using `tool_result` content blocks.
                #
                # There are two types of tools: **client tools** and **server tools**. The
                # behavior described below applies to client tools. For
                # [server tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/server-tools),
                # see their individual documentation as each has its own behavior (e.g., the
                # [web search tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-search-tool)).
                #
                # Each tool definition includes:
                #
                # - `name`: Name of the tool.
                # - `description`: Optional, but strongly-recommended description of the tool.
                # - `input_schema`: [JSON schema](https://json-schema.org/draft/2020-12) for the
                #   tool `input` shape that the model will produce in `tool_use` output content
                #   blocks.
                #
                # For example, if you defined `tools` as:
                #
                # ```json
                # [
                #   {
                #     "name": "get_stock_price",
                #     "description": "Get the current stock price for a given ticker symbol.",
                #     "input_schema": {
                #       "type": "object",
                #       "properties": {
                #         "ticker": {
                #           "type": "string",
                #           "description": "The stock ticker symbol, e.g. AAPL for Apple Inc."
                #         }
                #       },
                #       "required": ["ticker"]
                #     }
                #   }
                # ]
                # ```
                #
                # And then asked the model "What's the S&P 500 at today?", the model might produce
                # `tool_use` content blocks in the response like this:
                #
                # ```json
                # [
                #   {
                #     "type": "tool_use",
                #     "id": "toolu_01D7FLrfh4GYq7yT1ULFeyMV",
                #     "name": "get_stock_price",
                #     "input": { "ticker": "^GSPC" }
                #   }
                # ]
                # ```
                #
                # You might then run your `get_stock_price` tool with `{"ticker": "^GSPC"}` as an
                # input, and return the following back to the model in a subsequent `user`
                # message:
                #
                # ```json
                # [
                #   {
                #     "type": "tool_result",
                #     "tool_use_id": "toolu_01D7FLrfh4GYq7yT1ULFeyMV",
                #     "content": "259.75 USD"
                #   }
                # ]
                # ```
                #
                # Tools can be used for workflows that include running client-side tools and
                # functions, or more generally whenever you want the model to produce a particular
                # JSON structure of output.
                #
                # See our
                # [guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/overview)
                # for more details.
                tools: nil
              )
              end

              sig do
                override.returns(
                  {
                    max_tokens: Integer,
                    messages:
                      T::Array[
                        T.any(
                          Anthropic::Beta::BetaUserMessageParam,
                          Anthropic::Beta::BetaAssistantMessageParam,
                          Anthropic::Beta::BetaSystemMessageParam
                        )
                      ],
                    model: T.any(Anthropic::Model::OrSymbol, String),
                    billing_policy:
                      T.nilable(Anthropic::Beta::BetaBillingPolicy),
                    cache_control:
                      T.nilable(Anthropic::Beta::BetaCacheControlEphemeral),
                    compaction:
                      T.nilable(Anthropic::Beta::BetaCompactionConfig),
                    container:
                      T.nilable(
                        T.any(Anthropic::Beta::BetaContainerParams, String)
                      ),
                    context_management:
                      T.nilable(Anthropic::Beta::BetaContextManagementConfig),
                    diagnostics:
                      T.nilable(Anthropic::Beta::BetaDiagnosticsParam),
                    fallback_credit_token:
                      T.nilable(
                        T.any(
                          Anthropic::Beta::BetaFallbackCreditTokenParam,
                          String
                        )
                      ),
                    fallbacks:
                      T.nilable(
                        T.any(
                          Symbol,
                          T::Array[Anthropic::Beta::BetaFallbackParam]
                        )
                      ),
                    inference_geo: T.nilable(String),
                    mcp_servers:
                      T::Array[
                        Anthropic::Beta::BetaRequestMCPServerURLDefinition
                      ],
                    metadata: Anthropic::Beta::BetaMetadata,
                    output_config: Anthropic::Beta::BetaOutputConfig,
                    output_format:
                      T.nilable(Anthropic::Beta::BetaJSONOutputFormat),
                    resumption:
                      T.nilable(
                        T.any(
                          Anthropic::Beta::BetaResumptionEnabled,
                          Anthropic::Beta::BetaResumptionDisabled
                        )
                      ),
                    server_timeout_minutes: T.nilable(Integer),
                    service_tier:
                      Anthropic::Beta::Messages::BatchCreateParams::Request::Params::ServiceTier::OrSymbol,
                    speed:
                      T.nilable(
                        Anthropic::Beta::Messages::BatchCreateParams::Request::Params::Speed::OrSymbol
                      ),
                    stop_sequences: T::Array[String],
                    stream: T::Boolean,
                    system_:
                      Anthropic::Beta::Messages::BatchCreateParams::Request::Params::System::Variants,
                    thinking:
                      T.any(
                        Anthropic::Beta::BetaThinkingConfigEnabled,
                        Anthropic::Beta::BetaThinkingConfigDisabled,
                        Anthropic::Beta::BetaThinkingConfigBetweenTools,
                        Anthropic::Beta::BetaThinkingConfigAdaptive
                      ),
                    thread:
                      T.nilable(
                        T.any(
                          Anthropic::Beta::BetaThreadCreateParams,
                          Anthropic::Beta::BetaThreadContinueParams
                        )
                      ),
                    tool_choice:
                      T.any(
                        Anthropic::Beta::BetaToolChoiceAuto,
                        Anthropic::Beta::BetaToolChoiceAny,
                        Anthropic::Beta::BetaToolChoiceTool,
                        Anthropic::Beta::BetaToolChoiceNone
                      ),
                    tools:
                      T::Array[
                        T.any(
                          Anthropic::Beta::BetaTool,
                          Anthropic::Beta::BetaToolBash20241022,
                          Anthropic::Beta::BetaToolBash20250124,
                          Anthropic::Beta::BetaCodeExecutionTool20250522,
                          Anthropic::Beta::BetaCodeExecutionTool20250825,
                          Anthropic::Beta::BetaCodeExecutionTool20260120,
                          Anthropic::Beta::BetaCodeExecutionTool20260521,
                          Anthropic::Beta::BetaBrowserToolset20260801,
                          Anthropic::Beta::BetaToolComputerUse20241022,
                          Anthropic::Beta::BetaMemoryTool20250818,
                          Anthropic::Beta::BetaToolComputerUse20250124,
                          Anthropic::Beta::BetaToolTextEditor20241022,
                          Anthropic::Beta::BetaToolComputerUse20251124,
                          Anthropic::Beta::BetaComputerToolset20260801,
                          Anthropic::Beta::BetaToolTextEditor20250124,
                          Anthropic::Beta::BetaToolTextEditor20250429,
                          Anthropic::Beta::BetaToolTextEditor20250728,
                          Anthropic::Beta::BetaWebSearchTool20250305,
                          Anthropic::Beta::BetaWebFetchTool20250910,
                          Anthropic::Beta::BetaWebSearchTool20260209,
                          Anthropic::Beta::BetaWebFetchTool20260209,
                          Anthropic::Beta::BetaWebFetchTool20260309,
                          Anthropic::Beta::BetaWebSearchTool20260318,
                          Anthropic::Beta::BetaWebFetchTool20260318,
                          Anthropic::Beta::BetaAdvisorTool20260301,
                          Anthropic::Beta::BetaToolSearchToolBm25_20251119,
                          Anthropic::Beta::BetaToolSearchToolRegex20251119,
                          Anthropic::Beta::BetaMCPToolset,
                          Anthropic::Beta::BetaWaitTool20261101
                        )
                      ]
                  }
                )
              end
              def to_hash
              end

              # Container identifier for reuse across requests.
              module Container
                extend Anthropic::Internal::Type::Union

                Variants =
                  T.type_alias do
                    T.any(Anthropic::Beta::BetaContainerParams, String)
                  end

                sig do
                  override.returns(
                    T::Array[
                      Anthropic::Beta::Messages::BatchCreateParams::Request::Params::Container::Variants
                    ]
                  )
                end
                def self.variants
                end
              end

              # The `fallback_credit_token` from a prior refusal's `stop_details`.
              #
              # When a preceding request was refused and returned a `fallback_credit_token`,
              # pass that code here on the retry to have the retry's cache-creation tokens for
              # the prefix that was warm on the refused model billed at the cache-read rate.
              # Must be redeemed by the same organization and workspace, with the same request
              # body (optionally extended by one appended `assistant` message whose content is
              # the partial text — with any trailing whitespace stripped from the final text
              # block — and paired server-tool blocks streamed before the refusal; the
              # appended-assistant form is not available for requests with `output_format` set
              # or forced `tool_choice`), on an eligible fallback model, on the same platform,
              # and within 5 minutes of the refusal; a mismatch is a 400. A token minted
              # mid-server-tool-loop whose partial content was continuable may only be redeemed
              # with the appended-assistant form — if an exact-body retry is rejected with a 400
              # saying the token must be redeemed by continuing the partial response, retry with
              # the appended-assistant form instead.
              #
              # When the appended-assistant form is used on a model that otherwise disallows
              # assistant-turn prefill, this token also authorizes that one prefill.
              module FallbackCreditToken
                extend Anthropic::Internal::Type::Union

                Variants =
                  T.type_alias do
                    T.any(Anthropic::Beta::BetaFallbackCreditTokenParam, String)
                  end

                sig do
                  override.returns(
                    T::Array[
                      Anthropic::Beta::Messages::BatchCreateParams::Request::Params::FallbackCreditToken::Variants
                    ]
                  )
                end
                def self.variants
                end
              end

              # Determines whether to use priority capacity (if available) or standard capacity
              # for this request.
              #
              # Anthropic offers different levels of service for your API requests. See
              # [service-tiers](https://platform.claude.com/docs/en/api/service-tiers) for
              # details.
              module ServiceTier
                extend Anthropic::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Anthropic::Beta::Messages::BatchCreateParams::Request::Params::ServiceTier
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                AUTO =
                  T.let(
                    :auto,
                    Anthropic::Beta::Messages::BatchCreateParams::Request::Params::ServiceTier::TaggedSymbol
                  )
                STANDARD_ONLY =
                  T.let(
                    :standard_only,
                    Anthropic::Beta::Messages::BatchCreateParams::Request::Params::ServiceTier::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Anthropic::Beta::Messages::BatchCreateParams::Request::Params::ServiceTier::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # The inference speed mode for this request. `"fast"` enables high
              # output-tokens-per-second inference.
              #
              # Some models require the `fast-mode-2026-02-01` beta header when `speed` is
              # `"fast"`. See
              # [fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode) for
              # which models.
              module Speed
                extend Anthropic::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Anthropic::Beta::Messages::BatchCreateParams::Request::Params::Speed
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                STANDARD =
                  T.let(
                    :standard,
                    Anthropic::Beta::Messages::BatchCreateParams::Request::Params::Speed::TaggedSymbol
                  )
                FAST =
                  T.let(
                    :fast,
                    Anthropic::Beta::Messages::BatchCreateParams::Request::Params::Speed::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Anthropic::Beta::Messages::BatchCreateParams::Request::Params::Speed::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              # System prompt.
              #
              # A system prompt is a way of providing context and instructions to Claude, such
              # as specifying a particular goal or role. See our
              # [guide to system prompts](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices#give-claude-a-role).
              module System
                extend Anthropic::Internal::Type::Union

                Variants =
                  T.type_alias do
                    T.any(String, T::Array[Anthropic::Beta::BetaTextBlockParam])
                  end

                sig do
                  override.returns(
                    T::Array[
                      Anthropic::Beta::Messages::BatchCreateParams::Request::Params::System::Variants
                    ]
                  )
                end
                def self.variants
                end

                BetaTextBlockParamArray =
                  T.let(
                    Anthropic::Internal::Type::ArrayOf[
                      Anthropic::Beta::BetaTextBlockParam
                    ],
                    Anthropic::Internal::Type::Converter
                  )
              end
            end
          end
        end
      end
    end
  end
end
