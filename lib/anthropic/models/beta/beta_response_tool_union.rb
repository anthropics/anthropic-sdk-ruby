# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module BetaResponseToolUnion
        extend Anthropic::Internal::Type::Union

        # A custom tool definition, as sent.
        variant -> { Anthropic::Beta::BetaResponseTool }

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
        #   @return [Array(Anthropic::Models::Beta::BetaResponseTool, Anthropic::Models::Beta::BetaToolBash20241022, Anthropic::Models::Beta::BetaToolBash20250124, Anthropic::Models::Beta::BetaCodeExecutionTool20250522, Anthropic::Models::Beta::BetaCodeExecutionTool20250825, Anthropic::Models::Beta::BetaCodeExecutionTool20260120, Anthropic::Models::Beta::BetaCodeExecutionTool20260521, Anthropic::Models::Beta::BetaBrowserToolset20260801, Anthropic::Models::Beta::BetaToolComputerUse20241022, Anthropic::Models::Beta::BetaMemoryTool20250818, Anthropic::Models::Beta::BetaToolComputerUse20250124, Anthropic::Models::Beta::BetaToolTextEditor20241022, Anthropic::Models::Beta::BetaToolComputerUse20251124, Anthropic::Models::Beta::BetaComputerToolset20260801, Anthropic::Models::Beta::BetaToolTextEditor20250124, Anthropic::Models::Beta::BetaToolTextEditor20250429, Anthropic::Models::Beta::BetaToolTextEditor20250728, Anthropic::Models::Beta::BetaWebSearchTool20250305, Anthropic::Models::Beta::BetaWebFetchTool20250910, Anthropic::Models::Beta::BetaWebSearchTool20260209, Anthropic::Models::Beta::BetaWebFetchTool20260209, Anthropic::Models::Beta::BetaWebFetchTool20260309, Anthropic::Models::Beta::BetaWebSearchTool20260318, Anthropic::Models::Beta::BetaWebFetchTool20260318, Anthropic::Models::Beta::BetaAdvisorTool20260301, Anthropic::Models::Beta::BetaToolSearchToolBm25_20251119, Anthropic::Models::Beta::BetaToolSearchToolRegex20251119, Anthropic::Models::Beta::BetaMCPToolset, Anthropic::Models::Beta::BetaWaitTool20261101)]
      end
    end

    BetaResponseToolUnion = Beta::BetaResponseToolUnion
  end
end
