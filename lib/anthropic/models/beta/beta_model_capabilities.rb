# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaModelCapabilities < Anthropic::Internal::Type::BaseModel
        # @!attribute async_tools
        #   Whether the model accepts async tools: the `wait_20261101` tool, a `tool_result`
        #   whose `status` is `running`, and later results for the same tool call. When
        #   `supported` is false, a request that uses any of them gets a 400 from this
        #   model.
        #
        #   @return [Anthropic::Models::Beta::BetaCapabilitySupport]
        required :async_tools, -> { Anthropic::Beta::BetaCapabilitySupport }

        # @!attribute batch
        #   Whether the model supports the Batch API.
        #
        #   @return [Anthropic::Models::Beta::BetaCapabilitySupport]
        required :batch, -> { Anthropic::Beta::BetaCapabilitySupport }

        # @!attribute citations
        #   Whether the model supports citation generation.
        #
        #   @return [Anthropic::Models::Beta::BetaCapabilitySupport]
        required :citations, -> { Anthropic::Beta::BetaCapabilitySupport }

        # @!attribute code_execution
        #   Whether code that the model runs in the code execution tool can call the
        #   request's other tools, as in programmatic tool calling and dynamic filtering for
        #   web search and web fetch. Support for the code execution tool itself is in
        #   `server_tools.code_execution`.
        #
        #   @return [Anthropic::Models::Beta::BetaCapabilitySupport]
        required :code_execution, -> { Anthropic::Beta::BetaCapabilitySupport }

        # @!attribute compaction
        #   Server-side compaction support (the top-level `compaction` parameter) and the
        #   accepted `compaction.type` values.
        #
        #   @return [Anthropic::Models::Beta::BetaCompactionCapability, nil]
        required :compaction, -> { Anthropic::Beta::BetaCompactionCapability }, nil?: true

        # @!attribute context_management
        #   Context management support and available strategies.
        #
        #   @return [Anthropic::Models::Beta::BetaContextManagementCapability]
        required :context_management, -> { Anthropic::Beta::BetaContextManagementCapability }

        # @!attribute effort
        #   Effort (reasoning_effort) support and available levels.
        #
        #   @return [Anthropic::Models::Beta::BetaEffortCapability]
        required :effort, -> { Anthropic::Beta::BetaEffortCapability }

        # @!attribute image_input
        #   Whether the model accepts image content blocks.
        #
        #   @return [Anthropic::Models::Beta::BetaCapabilitySupport]
        required :image_input, -> { Anthropic::Beta::BetaCapabilitySupport }

        # @!attribute pdf_input
        #   Whether the model accepts PDF content blocks.
        #
        #   @return [Anthropic::Models::Beta::BetaCapabilitySupport]
        required :pdf_input, -> { Anthropic::Beta::BetaCapabilitySupport }

        # @!attribute server_tools
        #   Whether this model supports the web search and code execution server tools.
        #   `supported` is true when the model supports at least one of the tools. A
        #   supported tool can still be rejected for your organization, for example when an
        #   admin has turned web search off.
        #
        #   @return [Anthropic::Models::Beta::BetaServerToolsCapability]
        required :server_tools, -> { Anthropic::Beta::BetaServerToolsCapability }

        # @!attribute structured_outputs
        #   Whether the model supports structured output / JSON mode / strict tool schemas.
        #
        #   @return [Anthropic::Models::Beta::BetaCapabilitySupport]
        required :structured_outputs, -> { Anthropic::Beta::BetaCapabilitySupport }

        # @!attribute thinking
        #   Thinking capability and supported type configurations.
        #
        #   @return [Anthropic::Models::Beta::BetaThinkingCapability]
        required :thinking, -> { Anthropic::Beta::BetaThinkingCapability }

        # @!method initialize(async_tools:, batch:, citations:, code_execution:, compaction:, context_management:, effort:, image_input:, pdf_input:, server_tools:, structured_outputs:, thinking:)
        #   Model capability information.
        #
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Beta::BetaModelCapabilities} for more details.
        #
        #   @param async_tools [Anthropic::Models::Beta::BetaCapabilitySupport] Whether the model accepts async tools: the `wait_20261101` tool, a `tool_result`
        #
        #   @param batch [Anthropic::Models::Beta::BetaCapabilitySupport] Whether the model supports the Batch API.
        #
        #   @param citations [Anthropic::Models::Beta::BetaCapabilitySupport] Whether the model supports citation generation.
        #
        #   @param code_execution [Anthropic::Models::Beta::BetaCapabilitySupport] Whether code that the model runs in the code execution tool can call the request
        #
        #   @param compaction [Anthropic::Models::Beta::BetaCompactionCapability, nil] Server-side compaction support (the top-level `compaction` parameter) and the ac
        #
        #   @param context_management [Anthropic::Models::Beta::BetaContextManagementCapability] Context management support and available strategies.
        #
        #   @param effort [Anthropic::Models::Beta::BetaEffortCapability] Effort (reasoning_effort) support and available levels.
        #
        #   @param image_input [Anthropic::Models::Beta::BetaCapabilitySupport] Whether the model accepts image content blocks.
        #
        #   @param pdf_input [Anthropic::Models::Beta::BetaCapabilitySupport] Whether the model accepts PDF content blocks.
        #
        #   @param server_tools [Anthropic::Models::Beta::BetaServerToolsCapability] Whether this model supports the web search and code execution server tools.
        #
        #   @param structured_outputs [Anthropic::Models::Beta::BetaCapabilitySupport] Whether the model supports structured output / JSON mode / strict tool schemas.
        #
        #   @param thinking [Anthropic::Models::Beta::BetaThinkingCapability] Thinking capability and supported type configurations.
      end
    end

    BetaModelCapabilities = Beta::BetaModelCapabilities
  end
end
