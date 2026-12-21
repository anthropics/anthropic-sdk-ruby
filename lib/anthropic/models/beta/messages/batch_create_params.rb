# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Messages
        # @see Anthropic::Resources::Beta::Messages::Batches#create
        class BatchCreateParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          # @!attribute requests
          #   List of requests for prompt completion. Each is an individual request to create
          #   a Message.
          #
          #   @return [Array<Anthropic::Models::Beta::Messages::BatchCreateParams::Request>]
          required :requests,
                   -> {
                     Anthropic::Internal::Type::ArrayOf[Anthropic::Beta::Messages::BatchCreateParams::Request]
                   }

          # @!attribute betas
          #   Optional header to specify the beta version(s) you want to use.
          #
          #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
          optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

          # @!attribute user_profile_id
          #   The user profile ID to attribute the requests in this batch to. Use when acting
          #   on behalf of a party other than your organization. Applies to every request in
          #   the batch; an individual request whose `user_profile_id` body field conflicts
          #   with this header is errored.
          #
          #   @return [String, nil]
          optional :user_profile_id, String

          # @!attribute workspace_id
          #   Optional header to select the Workspace for this request. The value is a
          #   Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
          #
          #   Only needed for credentials that can act on more than one Workspace. A
          #   credential that belongs to a specific Workspace may omit it; if sent, it must
          #   match that Workspace.
          #
          #   @return [String, nil]
          optional :workspace_id, String

          # @!method initialize(requests:, betas: nil, user_profile_id: nil, workspace_id: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Messages::BatchCreateParams} for more details.
          #
          #   @param requests [Array<Anthropic::Models::Beta::Messages::BatchCreateParams::Request>] List of requests for prompt completion.
          #
          #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Optional header to specify the beta version(s) you want to use.
          #
          #   @param user_profile_id [String] The user profile ID to attribute the requests in this batch to.
          #
          #   @param workspace_id [String] Optional header to select the Workspace for this request.
          #
          #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]

          class Request < Anthropic::Internal::Type::BaseModel
            # @!attribute custom_id
            #   Developer-provided ID created for each request in a Message Batch. Useful for
            #   matching results to requests, as results may be given out of request order.
            #
            #   Must be unique for each request within the Message Batch.
            #
            #   @return [String]
            required :custom_id, String

            # @!attribute params
            #   Messages API creation parameters for the individual request.
            #
            #   See the
            #   [Messages API reference](https://platform.claude.com/docs/en/api/messages) for
            #   full documentation on available parameters.
            #
            #   @return [Anthropic::Models::Beta::Messages::BatchCreateParams::Request::Params]
            required :params, -> { Anthropic::Beta::Messages::BatchCreateParams::Request::Params }

            # @!method initialize(custom_id:, params:)
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Messages::BatchCreateParams::Request} for more
            #   details.
            #
            #   @param custom_id [String] Developer-provided ID created for each request in a Message Batch.
            #
            #   @param params [Anthropic::Models::Beta::Messages::BatchCreateParams::Request::Params] Messages API creation parameters for the individual request.

            # @see Anthropic::Models::Beta::Messages::BatchCreateParams::Request#params
            class Params < Anthropic::Internal::Type::BaseModel
              # @!attribute max_tokens
              #   The maximum number of tokens to generate before stopping.
              #
              #   Note that our models may stop _before_ reaching this maximum. The limit applies
              #   to each call to the requested model. A request that uses server tools can call
              #   the model more than once, so `usage.output_tokens` can exceed `max_tokens`.
              #
              #   Set to `0` to populate the
              #   [prompt cache](https://platform.claude.com/docs/en/build-with-claude/prompt-caching#pre-warming-the-cache)
              #   without generating a response.
              #
              #   Different models have different maximum values for this parameter. See
              #   [models](https://platform.claude.com/docs/en/about-claude/models/overview) for
              #   details.
              #
              #   @return [Integer]
              required :max_tokens, Integer

              # @!attribute messages
              #   Input messages.
              #
              #   Our models are trained to operate on alternating `user` and `assistant`
              #   conversational turns. When creating a new `Message`, you specify the prior
              #   conversational turns with the `messages` parameter, and the model then generates
              #   the next `Message` in the conversation. Consecutive `user` or `assistant` turns
              #   in your request will be combined into a single turn.
              #
              #   Each input message must be an object with a `role` and `content`. You can
              #   specify a single `user`-role message, or you can include multiple `user` and
              #   `assistant` messages.
              #
              #   If the final message uses the `assistant` role, the response content will
              #   continue immediately from the content in that message. This can be used to
              #   constrain part of the model's response. This is called prefill. On models that
              #   don't support prefill, creating a message that ends with a partial `assistant`
              #   response returns a 400 error. See
              #   [Prefill not supported](https://platform.claude.com/docs/en/api/errors#prefill-not-supported).
              #
              #   Example with a single `user` message:
              #
              #   ```json
              #   [{ "role": "user", "content": "Hello, Claude" }]
              #   ```
              #
              #   Example with multiple conversational turns:
              #
              #   ```json
              #   [
              #     { "role": "user", "content": "Hello there." },
              #     { "role": "assistant", "content": "Hi, I'm Claude. How can I help you?" },
              #     { "role": "user", "content": "Can you explain LLMs in plain English?" }
              #   ]
              #   ```
              #
              #   Example with a partially-filled response from Claude, for models that support
              #   prefill:
              #
              #   ```json
              #   [
              #     {
              #       "role": "user",
              #       "content": "What's the Greek name for Sun? (A) Sol (B) Helios (C) Sun"
              #     },
              #     { "role": "assistant", "content": "The best answer is (" }
              #   ]
              #   ```
              #
              #   Each input message `content` may be either a single `string` or an array of
              #   content blocks, where each block has a specific `type`. Using a `string` for
              #   `content` is shorthand for an array of one content block of type `"text"`. The
              #   following input messages are equivalent:
              #
              #   ```json
              #   { "role": "user", "content": "Hello, Claude" }
              #   ```
              #
              #   ```json
              #   { "role": "user", "content": [{ "type": "text", "text": "Hello, Claude" }] }
              #   ```
              #
              #   See
              #   [input examples](https://platform.claude.com/docs/en/build-with-claude/working-with-messages).
              #
              #   Note that if you want to include a
              #   [system prompt](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices#give-claude-a-role),
              #   you can use the top-level `system` parameter.
              #
              #   There is a limit of 100,000 messages in a single request.
              #
              #   @return [Array<Anthropic::Models::Beta::BetaUserMessageParam, Anthropic::Models::Beta::BetaAssistantMessageParam, Anthropic::Models::Beta::BetaSystemMessageParam>]
              required :messages,
                       -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::Beta::BetaMessageParam] }

              # @!attribute model
              #   The model that will complete your prompt.
              #
              #   See [models](https://docs.anthropic.com/en/docs/models-overview) for additional
              #   details and options.
              #
              #   @return [Symbol, String, Anthropic::Models::Model]
              required :model, union: -> { Anthropic::Model }

              # @!attribute billing_policy
              #   Declares which organization is billed for this request.
              #   `{"type": "billing_policy", "bill_to": "user_profile"}` bills the customer
              #   behind the user profile named in the `anthropic-user-profile-id` header, instead
              #   of your organization. If that customer has not linked an Anthropic organization
              #   to the profile, or has not allowed your organization to bill it, the request is
              #   rejected rather than billed to you. Omit the field, or send `"bill_to": "self"`
              #   (the default), to be billed as usual.
              #
              #   Message Batches does not currently support billing the customer behind a user
              #   profile. In a batch, omit the field or send `"bill_to": "self"`. A request in a
              #   batch that sets `"bill_to": "user_profile"` gets an `errored` result with an
              #   `invalid_request_error`, nobody is billed for it, and the batch's other requests
              #   run as usual.
              #
              #   @return [Anthropic::Models::Beta::BetaBillingPolicy, nil]
              optional :billing_policy, -> { Anthropic::Beta::BetaBillingPolicy }, nil?: true

              # @!attribute cache_control
              #   Top-level cache control automatically applies a cache_control marker to the last
              #   cacheable block in the request.
              #
              #   @return [Anthropic::Models::Beta::BetaCacheControlEphemeral, nil]
              optional :cache_control, -> { Anthropic::Beta::BetaCacheControlEphemeral }, nil?: true

              # @!attribute compaction
              #   Compaction configuration.
              #
              #   When set on `POST /v1/messages`, the request is a compaction request: the
              #   conversation in `messages` is summarized and the response holds only the
              #   resulting `compaction` block (`stop_reason` `"compaction"`), which later
              #   requests send first in `messages` in place of the messages it summarizes.
              #   `POST /v1/messages/count_tokens` accepts this parameter and ignores it: the
              #   count it returns is for the conversation in `messages` as sent. Cannot be
              #   combined with `context_management`.
              #
              #   @return [Anthropic::Models::Beta::BetaCompactionConfig, nil]
              optional :compaction, -> { Anthropic::Beta::BetaCompactionConfig }, nil?: true

              # @!attribute container
              #   Container identifier for reuse across requests.
              #
              #   @return [Anthropic::Models::Beta::BetaContainerParams, String, nil]
              optional :container,
                       union: -> { Anthropic::Beta::Messages::BatchCreateParams::Request::Params::Container },
                       nil?: true

              # @!attribute context_management
              #   Context management configuration.
              #
              #   This allows you to control how Claude manages context across multiple requests,
              #   such as whether to clear function results or not.
              #
              #   @return [Anthropic::Models::Beta::BetaContextManagementConfig, nil]
              optional :context_management, -> { Anthropic::Beta::BetaContextManagementConfig }, nil?: true

              # @!attribute diagnostics
              #   Request-level diagnostics. Supply `previous_message_id` to have the response
              #   include `diagnostics.cache_miss_reason` explaining any prompt-cache divergence
              #   from that prior request.
              #
              #   @return [Anthropic::Models::Beta::BetaDiagnosticsParam, nil]
              optional :diagnostics, -> { Anthropic::Beta::BetaDiagnosticsParam }, nil?: true

              # @!attribute fallback_credit_token
              #   The `fallback_credit_token` from a prior refusal's `stop_details`.
              #
              #   When a preceding request was refused and returned a `fallback_credit_token`,
              #   pass that code here on the retry to have the retry's cache-creation tokens for
              #   the prefix that was warm on the refused model billed at the cache-read rate.
              #   Must be redeemed by the same organization and workspace, with the same request
              #   body (optionally extended by one appended `assistant` message whose content is
              #   the partial text — with any trailing whitespace stripped from the final text
              #   block — and paired server-tool blocks streamed before the refusal; the
              #   appended-assistant form is not available for requests with `output_format` set
              #   or forced `tool_choice`), on an eligible fallback model, on the same platform,
              #   and within 5 minutes of the refusal; a mismatch is a 400. A token minted
              #   mid-server-tool-loop whose partial content was continuable may only be redeemed
              #   with the appended-assistant form — if an exact-body retry is rejected with a 400
              #   saying the token must be redeemed by continuing the partial response, retry with
              #   the appended-assistant form instead.
              #
              #   When the appended-assistant form is used on a model that otherwise disallows
              #   assistant-turn prefill, this token also authorizes that one prefill.
              #
              #   @return [Anthropic::Models::Beta::BetaFallbackCreditTokenParam, String, nil]
              optional :fallback_credit_token,
                       union: -> {
                         Anthropic::Beta::Messages::BatchCreateParams::Request::Params::FallbackCreditToken
                       },
                       nil?: true

              # @!attribute fallbacks
              #   Opt-in server-side retry on one or more substitute models when the requested
              #   model declines for policy reasons. Tried in order: if the first entry also
              #   declines, the second is tried, and so on. Some models don't support fallbacks;
              #   on those models, a list of fallback models returns a 400 error. See
              #   [Server-side fallback](https://platform.claude.com/docs/en/build-with-claude/refusals-and-fallback#server-side-fallback).
              #   The string "default" requests the requested model's server-defined default
              #   fallback configuration. On a model that doesn't support fallbacks, the request
              #   runs on the requested model alone, so a declined request stays declined.
              #
              #   @return [Symbol, :default, Array<Anthropic::Models::Beta::BetaFallbackParam>, nil]
              optional :fallbacks, union: -> { Anthropic::Beta::BetaFallbacksParam }, nil?: true

              # @!attribute inference_geo
              #   Specifies the geographic region for inference processing. If not specified, the
              #   workspace's `default_inference_geo` is used.
              #
              #   @return [String, nil]
              optional :inference_geo, String, nil?: true

              # @!attribute mcp_servers
              #   MCP servers to be utilized in this request
              #
              #   @return [Array<Anthropic::Models::Beta::BetaRequestMCPServerURLDefinition>, nil]
              optional :mcp_servers,
                       -> {
                         Anthropic::Internal::Type::ArrayOf[
                           Anthropic::Beta::BetaRequestMCPServerURLDefinition
                         ]
                       }

              # @!attribute metadata
              #   An object describing metadata about the request.
              #
              #   @return [Anthropic::Models::Beta::BetaMetadata, nil]
              optional :metadata, -> { Anthropic::Beta::BetaMetadata }

              # @!attribute output_config
              #   Configuration options for the model's output, such as the output format.
              #
              #   @return [Anthropic::Models::Beta::BetaOutputConfig, nil]
              optional :output_config, -> { Anthropic::Beta::BetaOutputConfig }

              # @!attribute output_format
              #   @deprecated Use `output_config.format` instead. This parameter will be removed in a future
              #   release.
              #
              #   A schema to specify Claude's output format in responses. `output_config.format`
              #   replaces this parameter. See
              #   [structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs)
              #
              #   @return [Anthropic::Models::Beta::BetaJSONOutputFormat, nil]
              optional :output_format, -> { Anthropic::Beta::BetaJSONOutputFormat }, nil?: true

              # @!attribute resumption
              #   With `{"type": "enabled"}`, a response that stops at `max_tokens`, the server
              #   timeout, `pause_turn` or a refusal leaves any incomplete block out of `content`,
              #   and `stop_details.resumption` says whether a token continues the turn. After a
              #   refusal, the token is for another model. `{"type": "disabled"}`, the default,
              #   returns no token.
              #
              #   @return [Anthropic::Models::Beta::BetaResumptionEnabled, Anthropic::Models::Beta::BetaResumptionDisabled, nil]
              optional :resumption, union: -> { Anthropic::Beta::BetaResumptionParam }, nil?: true

              # @!attribute server_timeout_minutes
              #   How many minutes the server works on the request: an integer from 15 to 60. The
              #   default is 60. The value is an upper bound and is not precise. A request that is
              #   still running at the timeout ends in a `timeout_error`. With `resumption`
              #   enabled, it ends with `stop_reason: "server_timeout"` instead, unless it has no
              #   new output or the server cannot stop it cleanly. A client that enables
              #   `resumption` can set its own timeout to the same value.
              #
              #   @return [Integer, nil]
              optional :server_timeout_minutes, Integer, nil?: true

              # @!attribute service_tier
              #   Determines whether to use priority capacity (if available) or standard capacity
              #   for this request.
              #
              #   Anthropic offers different levels of service for your API requests. See
              #   [service-tiers](https://platform.claude.com/docs/en/api/service-tiers) for
              #   details.
              #
              #   @return [Symbol, Anthropic::Models::Beta::Messages::BatchCreateParams::Request::Params::ServiceTier, nil]
              optional :service_tier,
                       enum: -> { Anthropic::Beta::Messages::BatchCreateParams::Request::Params::ServiceTier }

              # @!attribute speed
              #   The inference speed mode for this request. `"fast"` enables high
              #   output-tokens-per-second inference.
              #
              #   Some models require the `fast-mode-2026-02-01` beta header when `speed` is
              #   `"fast"`. See
              #   [fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode) for
              #   which models.
              #
              #   @return [Symbol, Anthropic::Models::Beta::Messages::BatchCreateParams::Request::Params::Speed, nil]
              optional :speed,
                       enum: -> { Anthropic::Beta::Messages::BatchCreateParams::Request::Params::Speed },
                       nil?: true

              # @!attribute stop_sequences
              #   Custom text sequences that will cause the model to stop generating.
              #
              #   Our models will normally stop when they have naturally completed their turn,
              #   which will result in a response `stop_reason` of `"end_turn"`.
              #
              #   If you want the model to stop generating when it encounters custom strings of
              #   text, you can use the `stop_sequences` parameter. If the model encounters one of
              #   the custom sequences, the response `stop_reason` value will be `"stop_sequence"`
              #   and the response `stop_sequence` value will contain the matched stop sequence.
              #
              #   @return [Array<String>, nil]
              optional :stop_sequences, Anthropic::Internal::Type::ArrayOf[String]

              # @!attribute stream
              #   Whether to incrementally stream the response using server-sent events. When
              #   `true`, SDKs return a raw event stream.
              #
              #   In the TypeScript, Python and Ruby SDKs, the recommended way to stream is
              #   `messages.stream()`. It sets `stream` for you and accumulates the events into
              #   the final message. See
              #   [Streaming with SDKs](https://platform.claude.com/docs/en/build-with-claude/streaming#streaming-with-sdks)
              #   for an example in each language.
              #
              #   @return [Boolean, nil]
              optional :stream, Anthropic::Internal::Type::Boolean

              # @!attribute system_
              #   System prompt.
              #
              #   A system prompt is a way of providing context and instructions to Claude, such
              #   as specifying a particular goal or role. See our
              #   [guide to system prompts](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices#give-claude-a-role).
              #
              #   @return [String, Array<Anthropic::Models::Beta::BetaTextBlockParam>, nil]
              optional :system_,
                       union: -> { Anthropic::Beta::Messages::BatchCreateParams::Request::Params::System },
                       api_name: :system

              # @!attribute thinking
              #   Configuration for Claude's thinking.
              #
              #   With `{"type": "adaptive"}`, Claude decides when and how much to think. With
              #   `{"type": "enabled"}` (manual extended thinking), you set a `budget_tokens` of
              #   at least 1,024. Thinking tokens count toward your `max_tokens` limit.
              #
              #   Which `type` values are accepted, and what happens when you omit `thinking`,
              #   depend on the model. See
              #   [thinking](https://platform.claude.com/docs/en/build-with-claude/thinking#configuring-thinking)
              #   for each model's behavior.
              #
              #   @return [Anthropic::Models::Beta::BetaThinkingConfigEnabled, Anthropic::Models::Beta::BetaThinkingConfigDisabled, Anthropic::Models::Beta::BetaThinkingConfigBetweenTools, Anthropic::Models::Beta::BetaThinkingConfigAdaptive, nil]
              optional :thinking, union: -> { Anthropic::Beta::BetaThinkingConfigParam }

              # @!attribute thread
              #   Server-held conversation state (a Thread). `{"type": "create"}` asks the server
              #   to hold this conversation's state under the response's `id`;
              #   `{"type": "continue", "previous_message_id": ...}` resumes from a previous
              #   response so only the new turn's messages are sent. The response shape is
              #   unchanged.
              #
              #   @return [Anthropic::Models::Beta::BetaThreadCreateParams, Anthropic::Models::Beta::BetaThreadContinueParams, nil]
              optional :thread, union: -> { Anthropic::Beta::BetaMessageThreadParam }, nil?: true

              # @!attribute tool_choice
              #   How the model should use the provided tools. The model can use a specific tool,
              #   any available tool, decide by itself, or not use tools at all.
              #
              #   @return [Anthropic::Models::Beta::BetaToolChoiceAuto, Anthropic::Models::Beta::BetaToolChoiceAny, Anthropic::Models::Beta::BetaToolChoiceTool, Anthropic::Models::Beta::BetaToolChoiceNone, nil]
              optional :tool_choice, union: -> { Anthropic::Beta::BetaToolChoice }

              # @!attribute tools
              #   Definitions of tools that the model may use.
              #
              #   If you include `tools` in your API request, the model may return `tool_use`
              #   content blocks that represent the model's use of those tools. You can then run
              #   those tools using the tool input generated by the model and then optionally
              #   return results back to the model using `tool_result` content blocks.
              #
              #   There are two types of tools: **client tools** and **server tools**. The
              #   behavior described below applies to client tools. For
              #   [server tools](https://platform.claude.com/docs/en/agents-and-tools/tool-use/server-tools),
              #   see their individual documentation as each has its own behavior (e.g., the
              #   [web search tool](https://platform.claude.com/docs/en/agents-and-tools/tool-use/web-search-tool)).
              #
              #   Each tool definition includes:
              #
              #   - `name`: Name of the tool.
              #   - `description`: Optional, but strongly-recommended description of the tool.
              #   - `input_schema`: [JSON schema](https://json-schema.org/draft/2020-12) for the
              #     tool `input` shape that the model will produce in `tool_use` output content
              #     blocks.
              #
              #   For example, if you defined `tools` as:
              #
              #   ```json
              #   [
              #     {
              #       "name": "get_stock_price",
              #       "description": "Get the current stock price for a given ticker symbol.",
              #       "input_schema": {
              #         "type": "object",
              #         "properties": {
              #           "ticker": {
              #             "type": "string",
              #             "description": "The stock ticker symbol, e.g. AAPL for Apple Inc."
              #           }
              #         },
              #         "required": ["ticker"]
              #       }
              #     }
              #   ]
              #   ```
              #
              #   And then asked the model "What's the S&P 500 at today?", the model might produce
              #   `tool_use` content blocks in the response like this:
              #
              #   ```json
              #   [
              #     {
              #       "type": "tool_use",
              #       "id": "toolu_01D7FLrfh4GYq7yT1ULFeyMV",
              #       "name": "get_stock_price",
              #       "input": { "ticker": "^GSPC" }
              #     }
              #   ]
              #   ```
              #
              #   You might then run your `get_stock_price` tool with `{"ticker": "^GSPC"}` as an
              #   input, and return the following back to the model in a subsequent `user`
              #   message:
              #
              #   ```json
              #   [
              #     {
              #       "type": "tool_result",
              #       "tool_use_id": "toolu_01D7FLrfh4GYq7yT1ULFeyMV",
              #       "content": "259.75 USD"
              #     }
              #   ]
              #   ```
              #
              #   Tools can be used for workflows that include running client-side tools and
              #   functions, or more generally whenever you want the model to produce a particular
              #   JSON structure of output.
              #
              #   See our
              #   [guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/overview)
              #   for more details.
              #
              #   @return [Array<Anthropic::Models::Beta::BetaTool, Anthropic::Models::Beta::BetaToolBash20241022, Anthropic::Models::Beta::BetaToolBash20250124, Anthropic::Models::Beta::BetaCodeExecutionTool20250522, Anthropic::Models::Beta::BetaCodeExecutionTool20250825, Anthropic::Models::Beta::BetaCodeExecutionTool20260120, Anthropic::Models::Beta::BetaCodeExecutionTool20260521, Anthropic::Models::Beta::BetaBrowserToolset20260801, Anthropic::Models::Beta::BetaToolComputerUse20241022, Anthropic::Models::Beta::BetaMemoryTool20250818, Anthropic::Models::Beta::BetaToolComputerUse20250124, Anthropic::Models::Beta::BetaToolTextEditor20241022, Anthropic::Models::Beta::BetaToolComputerUse20251124, Anthropic::Models::Beta::BetaComputerToolset20260801, Anthropic::Models::Beta::BetaToolTextEditor20250124, Anthropic::Models::Beta::BetaToolTextEditor20250429, Anthropic::Models::Beta::BetaToolTextEditor20250728, Anthropic::Models::Beta::BetaWebSearchTool20250305, Anthropic::Models::Beta::BetaWebFetchTool20250910, Anthropic::Models::Beta::BetaWebSearchTool20260209, Anthropic::Models::Beta::BetaWebFetchTool20260209, Anthropic::Models::Beta::BetaWebFetchTool20260309, Anthropic::Models::Beta::BetaWebSearchTool20260318, Anthropic::Models::Beta::BetaWebFetchTool20260318, Anthropic::Models::Beta::BetaAdvisorTool20260301, Anthropic::Models::Beta::BetaToolSearchToolBm25_20251119, Anthropic::Models::Beta::BetaToolSearchToolRegex20251119, Anthropic::Models::Beta::BetaMCPToolset, Anthropic::Models::Beta::BetaWaitTool20261101>, nil]
              optional :tools,
                       -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::Beta::BetaToolUnion] }

              # @!method initialize(max_tokens:, messages:, model:, billing_policy: nil, cache_control: nil, compaction: nil, container: nil, context_management: nil, diagnostics: nil, fallback_credit_token: nil, fallbacks: nil, inference_geo: nil, mcp_servers: nil, metadata: nil, output_config: nil, output_format: nil, resumption: nil, server_timeout_minutes: nil, service_tier: nil, speed: nil, stop_sequences: nil, stream: nil, system_: nil, thinking: nil, thread: nil, tool_choice: nil, tools: nil)
              #   Messages API creation parameters for the individual request.
              #
              #   See the
              #   [Messages API reference](https://platform.claude.com/docs/en/api/messages) for
              #   full documentation on available parameters.
              #
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Messages::BatchCreateParams::Request::Params} for more
              #   details.
              #
              #   @param max_tokens [Integer] The maximum number of tokens to generate before stopping.
              #
              #   @param messages [Array<Anthropic::Models::Beta::BetaUserMessageParam, Anthropic::Models::Beta::BetaAssistantMessageParam, Anthropic::Models::Beta::BetaSystemMessageParam>] Input messages.
              #
              #   @param model [Symbol, String, Anthropic::Models::Model] The model that will complete your prompt.
              #
              #   @param billing_policy [Anthropic::Models::Beta::BetaBillingPolicy, nil] Declares which organization is billed for this request.
              #
              #   @param cache_control [Anthropic::Models::Beta::BetaCacheControlEphemeral, nil] Top-level cache control automatically applies a cache_control marker to the…
              #
              #   @param compaction [Anthropic::Models::Beta::BetaCompactionConfig, nil] Compaction configuration.
              #
              #   @param container [Anthropic::Models::Beta::BetaContainerParams, String, nil] Container identifier for reuse across requests.
              #
              #   @param context_management [Anthropic::Models::Beta::BetaContextManagementConfig, nil] Context management configuration.
              #
              #   @param diagnostics [Anthropic::Models::Beta::BetaDiagnosticsParam, nil] Request-level diagnostics.
              #
              #   @param fallback_credit_token [Anthropic::Models::Beta::BetaFallbackCreditTokenParam, String, nil] The `fallback_credit_token` from a prior refusal's `stop_details`.
              #
              #   @param fallbacks [Symbol, :default, Array<Anthropic::Models::Beta::BetaFallbackParam>, nil] Opt-in server-side retry on one or more substitute models when the requested…
              #
              #   @param inference_geo [String, nil] Specifies the geographic region for inference processing.
              #
              #   @param mcp_servers [Array<Anthropic::Models::Beta::BetaRequestMCPServerURLDefinition>] MCP servers to be utilized in this request
              #
              #   @param metadata [Anthropic::Models::Beta::BetaMetadata] An object describing metadata about the request.
              #
              #   @param output_config [Anthropic::Models::Beta::BetaOutputConfig] Configuration options for the model's output, such as the output format.
              #
              #   @param output_format [Anthropic::Models::Beta::BetaJSONOutputFormat, nil] A schema to specify Claude's output format in responses.
              #
              #   @param resumption [Anthropic::Models::Beta::BetaResumptionEnabled, Anthropic::Models::Beta::BetaResumptionDisabled, nil] With `{"type": "enabled"}`, a response that stops at `max_tokens`, the server…
              #
              #   @param server_timeout_minutes [Integer, nil] How many minutes the server works on the request: an integer from 15 to 60.
              #
              #   @param service_tier [Symbol, Anthropic::Models::Beta::Messages::BatchCreateParams::Request::Params::ServiceTier] Determines whether to use priority capacity (if available) or standard capacity…
              #
              #   @param speed [Symbol, Anthropic::Models::Beta::Messages::BatchCreateParams::Request::Params::Speed, nil] The inference speed mode for this request.
              #
              #   @param stop_sequences [Array<String>] Custom text sequences that will cause the model to stop generating.
              #
              #   @param stream [Boolean] Whether to incrementally stream the response using server-sent events.
              #
              #   @param system_ [String, Array<Anthropic::Models::Beta::BetaTextBlockParam>] System prompt.
              #
              #   @param thinking [Anthropic::Models::Beta::BetaThinkingConfigEnabled, Anthropic::Models::Beta::BetaThinkingConfigDisabled, Anthropic::Models::Beta::BetaThinkingConfigBetweenTools, Anthropic::Models::Beta::BetaThinkingConfigAdaptive] Configuration for Claude's thinking.
              #
              #   @param thread [Anthropic::Models::Beta::BetaThreadCreateParams, Anthropic::Models::Beta::BetaThreadContinueParams, nil] Server-held conversation state (a Thread).
              #
              #   @param tool_choice [Anthropic::Models::Beta::BetaToolChoiceAuto, Anthropic::Models::Beta::BetaToolChoiceAny, Anthropic::Models::Beta::BetaToolChoiceTool, Anthropic::Models::Beta::BetaToolChoiceNone] How the model should use the provided tools.
              #
              #   @param tools [Array<Anthropic::Models::Beta::BetaTool, Anthropic::Models::Beta::BetaToolBash20241022, Anthropic::Models::Beta::BetaToolBash20250124, Anthropic::Models::Beta::BetaCodeExecutionTool20250522, Anthropic::Models::Beta::BetaCodeExecutionTool20250825, Anthropic::Models::Beta::BetaCodeExecutionTool20260120, Anthropic::Models::Beta::BetaCodeExecutionTool20260521, Anthropic::Models::Beta::BetaBrowserToolset20260801, Anthropic::Models::Beta::BetaToolComputerUse20241022, Anthropic::Models::Beta::BetaMemoryTool20250818, Anthropic::Models::Beta::BetaToolComputerUse20250124, Anthropic::Models::Beta::BetaToolTextEditor20241022, Anthropic::Models::Beta::BetaToolComputerUse20251124, Anthropic::Models::Beta::BetaComputerToolset20260801, Anthropic::Models::Beta::BetaToolTextEditor20250124, Anthropic::Models::Beta::BetaToolTextEditor20250429, Anthropic::Models::Beta::BetaToolTextEditor20250728, Anthropic::Models::Beta::BetaWebSearchTool20250305, Anthropic::Models::Beta::BetaWebFetchTool20250910, Anthropic::Models::Beta::BetaWebSearchTool20260209, Anthropic::Models::Beta::BetaWebFetchTool20260209, Anthropic::Models::Beta::BetaWebFetchTool20260309, Anthropic::Models::Beta::BetaWebSearchTool20260318, Anthropic::Models::Beta::BetaWebFetchTool20260318, Anthropic::Models::Beta::BetaAdvisorTool20260301, Anthropic::Models::Beta::BetaToolSearchToolBm25_20251119, Anthropic::Models::Beta::BetaToolSearchToolRegex20251119, Anthropic::Models::Beta::BetaMCPToolset, Anthropic::Models::Beta::BetaWaitTool20261101>] Definitions of tools that the model may use.

              # Container identifier for reuse across requests.
              #
              # @see Anthropic::Models::Beta::Messages::BatchCreateParams::Request::Params#container
              module Container
                extend Anthropic::Internal::Type::Union

                # Container parameters with skills to be loaded.
                variant -> { Anthropic::Beta::BetaContainerParams }

                variant String

                # @!method self.variants
                #   @return [Array(Anthropic::Models::Beta::BetaContainerParams, String)]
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
              #
              # @see Anthropic::Models::Beta::Messages::BatchCreateParams::Request::Params#fallback_credit_token
              module FallbackCreditToken
                extend Anthropic::Internal::Type::Union

                # Object form of ``fallback_credit_token``: the token plus a redemption
                # mode.
                #
                # Requires ``anthropic-beta: fallback-credit-2026-07-01``; without that
                # header the field accepts the bare string only. The bare string and the
                # mode-less object are equivalent (both select ``strict``), so wrapping
                # an existing token changes nothing by itself.
                variant -> { Anthropic::Beta::BetaFallbackCreditTokenParam }

                variant String

                # @!method self.variants
                #   @return [Array(Anthropic::Models::Beta::BetaFallbackCreditTokenParam, String)]
              end

              # Determines whether to use priority capacity (if available) or standard capacity
              # for this request.
              #
              # Anthropic offers different levels of service for your API requests. See
              # [service-tiers](https://platform.claude.com/docs/en/api/service-tiers) for
              # details.
              #
              # @see Anthropic::Models::Beta::Messages::BatchCreateParams::Request::Params#service_tier
              module ServiceTier
                extend Anthropic::Internal::Type::Enum

                AUTO = :auto
                STANDARD_ONLY = :standard_only

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # The inference speed mode for this request. `"fast"` enables high
              # output-tokens-per-second inference.
              #
              # Some models require the `fast-mode-2026-02-01` beta header when `speed` is
              # `"fast"`. See
              # [fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode) for
              # which models.
              #
              # @see Anthropic::Models::Beta::Messages::BatchCreateParams::Request::Params#speed
              module Speed
                extend Anthropic::Internal::Type::Enum

                STANDARD = :standard
                FAST = :fast

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # System prompt.
              #
              # A system prompt is a way of providing context and instructions to Claude, such
              # as specifying a particular goal or role. See our
              # [guide to system prompts](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices#give-claude-a-role).
              #
              # @see Anthropic::Models::Beta::Messages::BatchCreateParams::Request::Params#system_
              module System
                extend Anthropic::Internal::Type::Union

                variant String

                variant -> {
                  Anthropic::Models::Beta::Messages::BatchCreateParams::Request::Params::System::BetaTextBlockParamArray
                }

                # @!method self.variants
                #   @return [Array(String, Array<Anthropic::Models::Beta::BetaTextBlockParam>)]

                # @type [Anthropic::Internal::Type::Converter]
                BetaTextBlockParamArray =
                  Anthropic::Internal::Type::ArrayOf[-> { Anthropic::Beta::BetaTextBlockParam }]
              end
            end
          end
        end
      end
    end
  end
end
