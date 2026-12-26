# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      # @see Anthropic::Resources::Beta::Messages#count_tokens
      class MessageCountTokensParams < Anthropic::Internal::Type::BaseModel
        extend Anthropic::Internal::Type::RequestParameters::Converter
        include Anthropic::Internal::Type::RequestParameters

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
        #   Declares which organization is billed when this body is sent to `/v1/messages`.
        #   Accepted here so that you can count the tokens of the exact body you will send,
        #   and otherwise ignored: counting tokens bills nobody, so no user profile is
        #   required.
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

        # @!attribute context_management
        #   Context management configuration.
        #
        #   This allows you to control how Claude manages context across multiple requests,
        #   such as whether to clear function results or not.
        #
        #   @return [Anthropic::Models::Beta::BetaContextManagementConfig, nil]
        optional :context_management, -> { Anthropic::Beta::BetaContextManagementConfig }, nil?: true

        # @!attribute mcp_servers
        #   MCP servers to be utilized in this request
        #
        #   @return [Array<Anthropic::Models::Beta::BetaRequestMCPServerURLDefinition>, nil]
        optional :mcp_servers,
                 -> { Anthropic::Internal::Type::ArrayOf[Anthropic::Beta::BetaRequestMCPServerURLDefinition] }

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
        #   Accepted here so that you can count the request that continues a paused turn.
        #   The request must match the paused request in the fields that this endpoint
        #   accepts. The block that the token stands for is counted. Counting does not use
        #   the token up.
        #
        #   @return [Anthropic::Models::Beta::BetaResumptionEnabled, Anthropic::Models::Beta::BetaResumptionDisabled, nil]
        optional :resumption, union: -> { Anthropic::Beta::BetaResumptionParam }, nil?: true

        # @!attribute speed
        #   The inference speed mode for this request. `"fast"` enables high
        #   output-tokens-per-second inference.
        #
        #   Some models require the `fast-mode-2026-02-01` beta header when `speed` is
        #   `"fast"`. See
        #   [fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode) for
        #   which models.
        #
        #   @return [Symbol, Anthropic::Models::Beta::MessageCountTokensParams::Speed, nil]
        optional :speed, enum: -> { Anthropic::Beta::MessageCountTokensParams::Speed }, nil?: true

        # @!attribute system_
        #   System prompt.
        #
        #   A system prompt is a way of providing context and instructions to Claude, such
        #   as specifying a particular goal or role. See our
        #   [guide to system prompts](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices#give-claude-a-role).
        #
        #   @return [String, Array<Anthropic::Models::Beta::BetaTextBlockParam>, nil]
        optional :system_, union: -> { Anthropic::Beta::MessageCountTokensParams::System }, api_name: :system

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
                 -> {
                   Anthropic::Internal::Type::ArrayOf[union: Anthropic::Beta::MessageCountTokensParams::Tool]
                 }

        # @!attribute betas
        #   Optional header to specify the beta version(s) you want to use.
        #
        #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
        optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

        # @!attribute user_profile_id
        #   The user profile ID to attribute this request to. Use when acting on behalf of a
        #   party other than your organization.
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

        # @!method initialize(messages:, model:, billing_policy: nil, cache_control: nil, compaction: nil, context_management: nil, mcp_servers: nil, output_config: nil, output_format: nil, resumption: nil, speed: nil, system_: nil, thinking: nil, tool_choice: nil, tools: nil, betas: nil, user_profile_id: nil, workspace_id: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Beta::MessageCountTokensParams} for more details.
        #
        #   @param messages [Array<Anthropic::Models::Beta::BetaUserMessageParam, Anthropic::Models::Beta::BetaAssistantMessageParam, Anthropic::Models::Beta::BetaSystemMessageParam>] Input messages.
        #
        #   @param model [Symbol, String, Anthropic::Models::Model] The model that will complete your prompt.
        #
        #   @param billing_policy [Anthropic::Models::Beta::BetaBillingPolicy, nil] Declares which organization is billed when this body is sent to `/v1/messages`.
        #
        #   @param cache_control [Anthropic::Models::Beta::BetaCacheControlEphemeral, nil] Top-level cache control automatically applies a cache_control marker to the…
        #
        #   @param compaction [Anthropic::Models::Beta::BetaCompactionConfig, nil] Compaction configuration.
        #
        #   @param context_management [Anthropic::Models::Beta::BetaContextManagementConfig, nil] Context management configuration.
        #
        #   @param mcp_servers [Array<Anthropic::Models::Beta::BetaRequestMCPServerURLDefinition>] MCP servers to be utilized in this request
        #
        #   @param output_config [Anthropic::Models::Beta::BetaOutputConfig] Configuration options for the model's output, such as the output format.
        #
        #   @param output_format [Anthropic::Models::Beta::BetaJSONOutputFormat, nil] A schema to specify Claude's output format in responses.
        #
        #   @param resumption [Anthropic::Models::Beta::BetaResumptionEnabled, Anthropic::Models::Beta::BetaResumptionDisabled, nil] Accepted here so that you can count the request that continues a paused turn.
        #
        #   @param speed [Symbol, Anthropic::Models::Beta::MessageCountTokensParams::Speed, nil] The inference speed mode for this request.
        #
        #   @param system_ [String, Array<Anthropic::Models::Beta::BetaTextBlockParam>] System prompt.
        #
        #   @param thinking [Anthropic::Models::Beta::BetaThinkingConfigEnabled, Anthropic::Models::Beta::BetaThinkingConfigDisabled, Anthropic::Models::Beta::BetaThinkingConfigBetweenTools, Anthropic::Models::Beta::BetaThinkingConfigAdaptive] Configuration for Claude's thinking.
        #
        #   @param tool_choice [Anthropic::Models::Beta::BetaToolChoiceAuto, Anthropic::Models::Beta::BetaToolChoiceAny, Anthropic::Models::Beta::BetaToolChoiceTool, Anthropic::Models::Beta::BetaToolChoiceNone] How the model should use the provided tools.
        #
        #   @param tools [Array<Anthropic::Models::Beta::BetaTool, Anthropic::Models::Beta::BetaToolBash20241022, Anthropic::Models::Beta::BetaToolBash20250124, Anthropic::Models::Beta::BetaCodeExecutionTool20250522, Anthropic::Models::Beta::BetaCodeExecutionTool20250825, Anthropic::Models::Beta::BetaCodeExecutionTool20260120, Anthropic::Models::Beta::BetaCodeExecutionTool20260521, Anthropic::Models::Beta::BetaBrowserToolset20260801, Anthropic::Models::Beta::BetaToolComputerUse20241022, Anthropic::Models::Beta::BetaMemoryTool20250818, Anthropic::Models::Beta::BetaToolComputerUse20250124, Anthropic::Models::Beta::BetaToolTextEditor20241022, Anthropic::Models::Beta::BetaToolComputerUse20251124, Anthropic::Models::Beta::BetaComputerToolset20260801, Anthropic::Models::Beta::BetaToolTextEditor20250124, Anthropic::Models::Beta::BetaToolTextEditor20250429, Anthropic::Models::Beta::BetaToolTextEditor20250728, Anthropic::Models::Beta::BetaWebSearchTool20250305, Anthropic::Models::Beta::BetaWebFetchTool20250910, Anthropic::Models::Beta::BetaWebSearchTool20260209, Anthropic::Models::Beta::BetaWebFetchTool20260209, Anthropic::Models::Beta::BetaWebFetchTool20260309, Anthropic::Models::Beta::BetaWebSearchTool20260318, Anthropic::Models::Beta::BetaWebFetchTool20260318, Anthropic::Models::Beta::BetaAdvisorTool20260301, Anthropic::Models::Beta::BetaToolSearchToolBm25_20251119, Anthropic::Models::Beta::BetaToolSearchToolRegex20251119, Anthropic::Models::Beta::BetaMCPToolset, Anthropic::Models::Beta::BetaWaitTool20261101>] Definitions of tools that the model may use.
        #
        #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Optional header to specify the beta version(s) you want to use.
        #
        #   @param user_profile_id [String] The user profile ID to attribute this request to.
        #
        #   @param workspace_id [String] Optional header to select the Workspace for this request.
        #
        #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]

        # The inference speed mode for this request. `"fast"` enables high
        # output-tokens-per-second inference.
        #
        # Some models require the `fast-mode-2026-02-01` beta header when `speed` is
        # `"fast"`. See
        # [fast mode](https://platform.claude.com/docs/en/build-with-claude/fast-mode) for
        # which models.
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
        module System
          extend Anthropic::Internal::Type::Union

          variant String

          variant -> { Anthropic::Models::Beta::MessageCountTokensParams::System::BetaTextBlockParamArray }

          # @!method self.variants
          #   @return [Array(String, Array<Anthropic::Models::Beta::BetaTextBlockParam>)]

          # @type [Anthropic::Internal::Type::Converter]
          BetaTextBlockParamArray =
            Anthropic::Internal::Type::ArrayOf[-> { Anthropic::Beta::BetaTextBlockParam }]
        end

        module Tool
          extend Anthropic::Internal::Type::Union

          variant -> { Anthropic::Beta::BetaTool }

          variant -> { Anthropic::Beta::BetaToolBash20241022 }

          variant -> { Anthropic::Beta::BetaToolBash20250124 }

          variant -> { Anthropic::Beta::BetaCodeExecutionTool20250522 }

          variant -> { Anthropic::Beta::BetaCodeExecutionTool20250825 }

          # A `tools` entry for the code execution tool, version `code_execution_20260120`. It adds REPL state persistence to version `code_execution_20250825`.
          #
          # REPL state persistence applies with programmatic tool calling. With it, the Python interpreter state, such as variable bindings, persists across requests that reuse the container.
          #
          # See the [code execution tool guide](https://platform.claude.com/docs/en/agents-and-tools/tool-use/code-execution-tool#tool-versions) to learn what each tool version adds.
          variant -> { Anthropic::Beta::BetaCodeExecutionTool20260120 }

          # Code execution tool with REPL state persistence.
          variant -> { Anthropic::Beta::BetaCodeExecutionTool20260521 }

          # The browser toolset: a single ``tools[]`` entry (carrying no
          # ``name``) that declares the browser tool family. The model is served
          # the family's tool with any members disabled via ``configs`` removed
          # from its schema.
          variant -> { Anthropic::Beta::BetaBrowserToolset20260801 }

          variant -> { Anthropic::Beta::BetaToolComputerUse20241022 }

          variant -> { Anthropic::Beta::BetaMemoryTool20250818 }

          variant -> { Anthropic::Beta::BetaToolComputerUse20250124 }

          variant -> { Anthropic::Beta::BetaToolTextEditor20241022 }

          variant -> { Anthropic::Beta::BetaToolComputerUse20251124 }

          # The computer toolset: a single ``tools[]`` entry (carrying no
          # ``name``) that declares the computer tool family. The model is
          # served the family's tool with any members disabled via ``configs``
          # removed from its schema. Every member is enabled by default, zoom
          # included. The single-tool options ``display_number`` and
          # ``enable_zoom`` are not fields of a toolset entry — it carries only
          # ``type``, ``configs``, and ``cache_control``; zoom is controlled
          # via ``configs.zoom.enabled``.
          variant -> { Anthropic::Beta::BetaComputerToolset20260801 }

          variant -> { Anthropic::Beta::BetaToolTextEditor20250124 }

          variant -> { Anthropic::Beta::BetaToolTextEditor20250429 }

          variant -> { Anthropic::Beta::BetaToolTextEditor20250728 }

          variant -> { Anthropic::Beta::BetaWebSearchTool20250305 }

          variant -> { Anthropic::Beta::BetaWebFetchTool20250910 }

          variant -> { Anthropic::Beta::BetaWebSearchTool20260209 }

          variant -> { Anthropic::Beta::BetaWebFetchTool20260209 }

          # Web fetch tool with use_cache parameter for bypassing cached content.
          variant -> { Anthropic::Beta::BetaWebFetchTool20260309 }

          variant -> { Anthropic::Beta::BetaWebSearchTool20260318 }

          variant -> { Anthropic::Beta::BetaWebFetchTool20260318 }

          variant -> { Anthropic::Beta::BetaAdvisorTool20260301 }

          variant -> { Anthropic::Beta::BetaToolSearchToolBm25_20251119 }

          variant -> { Anthropic::Beta::BetaToolSearchToolRegex20251119 }

          # Configuration for a group of tools from an MCP server.
          #
          # Allows configuring enabled status and defer_loading for all tools
          # from an MCP server, with optional per-tool overrides.
          variant -> { Anthropic::Beta::BetaMCPToolset }

          # The tool that the model calls when it has nothing to do until a running
          # tool call has a result.
          #
          # Declare it from the first request of a conversation, so that `tools` does not
          # change midway. A request must declare it once `messages` holds a `tool_result`
          # whose `status` is `running`, or a later result for the same call.
          #
          # The API does not wait. After a `wait` call, send your next request when a
          # result is ready, or when any `timeout_seconds` in the `wait` call's input or
          # your `max_wait_seconds` has passed. In that request, answer the `wait` call
          # with a `tool_result` of its own, and send each ready result as a `tool_result`
          # with the `tool_use_id` of the call that it belongs to.
          variant -> { Anthropic::Beta::BetaWaitTool20261101 }

          # @!method self.variants
          #   @return [Array(Anthropic::Models::Beta::BetaTool, Anthropic::Models::Beta::BetaToolBash20241022, Anthropic::Models::Beta::BetaToolBash20250124, Anthropic::Models::Beta::BetaCodeExecutionTool20250522, Anthropic::Models::Beta::BetaCodeExecutionTool20250825, Anthropic::Models::Beta::BetaCodeExecutionTool20260120, Anthropic::Models::Beta::BetaCodeExecutionTool20260521, Anthropic::Models::Beta::BetaBrowserToolset20260801, Anthropic::Models::Beta::BetaToolComputerUse20241022, Anthropic::Models::Beta::BetaMemoryTool20250818, Anthropic::Models::Beta::BetaToolComputerUse20250124, Anthropic::Models::Beta::BetaToolTextEditor20241022, Anthropic::Models::Beta::BetaToolComputerUse20251124, Anthropic::Models::Beta::BetaComputerToolset20260801, Anthropic::Models::Beta::BetaToolTextEditor20250124, Anthropic::Models::Beta::BetaToolTextEditor20250429, Anthropic::Models::Beta::BetaToolTextEditor20250728, Anthropic::Models::Beta::BetaWebSearchTool20250305, Anthropic::Models::Beta::BetaWebFetchTool20250910, Anthropic::Models::Beta::BetaWebSearchTool20260209, Anthropic::Models::Beta::BetaWebFetchTool20260209, Anthropic::Models::Beta::BetaWebFetchTool20260309, Anthropic::Models::Beta::BetaWebSearchTool20260318, Anthropic::Models::Beta::BetaWebFetchTool20260318, Anthropic::Models::Beta::BetaAdvisorTool20260301, Anthropic::Models::Beta::BetaToolSearchToolBm25_20251119, Anthropic::Models::Beta::BetaToolSearchToolRegex20251119, Anthropic::Models::Beta::BetaMCPToolset, Anthropic::Models::Beta::BetaWaitTool20261101)]
        end
      end
    end
  end
end
