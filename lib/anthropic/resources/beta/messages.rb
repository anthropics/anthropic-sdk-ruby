# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Messages
        # @return [Anthropic::Resources::Beta::Messages::Batches]
        attr_reader :batches

        # Creates a message thread: a conversation that the API keeps between requests, so that
        # each turn sends only the messages that are new. It sends no request.
        #
        # Takes the keywords of {#create} except `thread` and `stream`. `messages` is optional and
        # seeds the history, which the first turn sends.
        #
        # @param params [Hash{Symbol=>Object}]
        #
        # @option params [Symbol] :unsupported_request_behavior What a turn does when the API cannot
        #   serve the request on a thread: `:error` (the default) raises the error, and
        #   `:continue_unthreaded` sends the turn again, and every later turn, with the whole
        #   history and no thread.
        #
        # @raise [ArgumentError] if `thread` or `stream` is given
        #
        # @raise [NotImplementedError] if the client's platform has no message threads
        #
        # @return [Anthropic::Helpers::Threads::BetaMessageThread]
        def thread(params)
          unless @client.message_threads?
            raise NotImplementedError.new(
              "Message threads are not available on this client. Use `#create` with the whole history instead."
            )
          end

          params = params.to_h.transform_keys(&:to_sym)
          unsupported_request_behavior = params.delete(:unsupported_request_behavior) || :error
          Anthropic::Helpers::Threads::BetaMessageThread.new(
            @client,
            params:,
            unsupported_request_behavior:
          )
        end

        # See {Anthropic::Resources::Beta::Messages#stream_raw} for streaming counterpart.
        #
        # Send a structured list of input messages with text and/or image content, and the
        # model will generate the next message in the conversation.
        #
        # The Messages API can be used for either single queries or stateless multi-turn
        # conversations.
        #
        # Learn more about the Messages API in our
        # [user guide](https://platform.claude.com/docs/en/get-started)
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::MessageCreateParams} for more details.
        #
        # @overload create(max_tokens:, messages:, model:, billing_policy: nil, cache_control: nil, compaction: nil, container: nil, context_management: nil, diagnostics: nil, fallback_credit_token: nil, fallbacks: nil, inference_geo: nil, mcp_servers: nil, metadata: nil, output_config: nil, output_format: nil, resumption: nil, server_timeout_minutes: nil, service_tier: nil, speed: nil, stop_sequences: nil, system_: nil, thinking: nil, thread: nil, tool_choice: nil, tools: nil, betas: nil, user_profile_id: nil, workspace_id: nil, request_options: {})
        #
        # @param max_tokens [Integer] Body param: The maximum number of tokens to generate before stopping.
        #
        # @param messages [Array<Anthropic::Models::Beta::BetaUserMessageParam, Anthropic::Models::Beta::BetaAssistantMessageParam, Anthropic::Models::Beta::BetaSystemMessageParam>] Body param: Input messages.
        #
        # @param model [Symbol, String, Anthropic::Models::Model] Body param: The model that will complete your prompt.
        #
        # @param billing_policy [Anthropic::Models::Beta::BetaBillingPolicy, nil] Body param: Declares which organization is billed for this request.
        #
        # @param cache_control [Anthropic::Models::Beta::BetaCacheControlEphemeral, nil] Body param: Top-level cache control automatically applies a cache_control…
        #
        # @param compaction [Anthropic::Models::Beta::BetaCompactionConfig, nil] Body param: Compaction configuration.
        #
        # @param container [Anthropic::Models::Beta::BetaContainerParams, String, nil] Body param: Container identifier for reuse across requests.
        #
        # @param context_management [Anthropic::Models::Beta::BetaContextManagementConfig, nil] Body param: Context management configuration.
        #
        # @param diagnostics [Anthropic::Models::Beta::BetaDiagnosticsParam, nil] Body param: Request-level diagnostics.
        #
        # @param fallback_credit_token [Anthropic::Models::Beta::BetaFallbackCreditTokenParam, String, nil] Body param: The `fallback_credit_token` from a prior refusal's `stop_details`.
        #
        # @param fallbacks [Symbol, :default, Array<Anthropic::Models::Beta::BetaFallbackParam>, nil] Body param: Opt-in server-side retry on one or more substitute models when the…
        #
        # @param inference_geo [String, nil] Body param: Specifies the geographic region for inference processing.
        #
        # @param mcp_servers [Array<Anthropic::Models::Beta::BetaRequestMCPServerURLDefinition>] Body param: MCP servers to be utilized in this request
        #
        # @param metadata [Anthropic::Models::Beta::BetaMetadata] Body param: An object describing metadata about the request.
        #
        # @param output_config [Anthropic::Models::Beta::BetaOutputConfig] Body param: Configuration options for the model's output, such as the output…
        #
        # @param output_format [Anthropic::Models::Beta::BetaJSONOutputFormat, nil] Deprecated: Use `output_config.format` instead.
        #
        # @param resumption [Anthropic::Models::Beta::BetaResumptionEnabled, Anthropic::Models::Beta::BetaResumptionDisabled, nil] Body param: With `{"type": "enabled"}`, a response that stops at `max_tokens`…
        #
        # @param server_timeout_minutes [Integer, nil] Body param: How many minutes the server works on the request: an integer from…
        #
        # @param service_tier [Symbol, Anthropic::Models::Beta::MessageCreateParams::ServiceTier] Body param: Determines whether to use priority capacity (if available) or…
        #
        # @param speed [Symbol, Anthropic::Models::Beta::MessageCreateParams::Speed, nil] Body param: The inference speed mode for this request.
        #
        # @param stop_sequences [Array<String>] Body param: Custom text sequences that will cause the model to stop generating.
        #
        # @param system_ [String, Array<Anthropic::Models::Beta::BetaTextBlockParam>] Body param: System prompt.
        #
        # @param thinking [Anthropic::Models::Beta::BetaThinkingConfigEnabled, Anthropic::Models::Beta::BetaThinkingConfigDisabled, Anthropic::Models::Beta::BetaThinkingConfigBetweenTools, Anthropic::Models::Beta::BetaThinkingConfigAdaptive] Body param: Configuration for Claude's thinking.
        #
        # @param thread [Anthropic::Models::Beta::BetaThreadCreateParams, Anthropic::Models::Beta::BetaThreadContinueParams, nil] Body param: Server-held conversation state (a Thread).
        #
        # @param tool_choice [Anthropic::Models::Beta::BetaToolChoiceAuto, Anthropic::Models::Beta::BetaToolChoiceAny, Anthropic::Models::Beta::BetaToolChoiceTool, Anthropic::Models::Beta::BetaToolChoiceNone] Body param: How the model should use the provided tools.
        #
        # @param tools [Array<Anthropic::Models::Beta::BetaTool, Anthropic::Models::Beta::BetaToolBash20241022, Anthropic::Models::Beta::BetaToolBash20250124, Anthropic::Models::Beta::BetaCodeExecutionTool20250522, Anthropic::Models::Beta::BetaCodeExecutionTool20250825, Anthropic::Models::Beta::BetaCodeExecutionTool20260120, Anthropic::Models::Beta::BetaCodeExecutionTool20260521, Anthropic::Models::Beta::BetaBrowserToolset20260801, Anthropic::Models::Beta::BetaToolComputerUse20241022, Anthropic::Models::Beta::BetaMemoryTool20250818, Anthropic::Models::Beta::BetaToolComputerUse20250124, Anthropic::Models::Beta::BetaToolTextEditor20241022, Anthropic::Models::Beta::BetaToolComputerUse20251124, Anthropic::Models::Beta::BetaComputerToolset20260801, Anthropic::Models::Beta::BetaToolTextEditor20250124, Anthropic::Models::Beta::BetaToolTextEditor20250429, Anthropic::Models::Beta::BetaToolTextEditor20250728, Anthropic::Models::Beta::BetaWebSearchTool20250305, Anthropic::Models::Beta::BetaWebFetchTool20250910, Anthropic::Models::Beta::BetaWebSearchTool20260209, Anthropic::Models::Beta::BetaWebFetchTool20260209, Anthropic::Models::Beta::BetaWebFetchTool20260309, Anthropic::Models::Beta::BetaWebSearchTool20260318, Anthropic::Models::Beta::BetaWebFetchTool20260318, Anthropic::Models::Beta::BetaAdvisorTool20260301, Anthropic::Models::Beta::BetaToolSearchToolBm25_20251119, Anthropic::Models::Beta::BetaToolSearchToolRegex20251119, Anthropic::Models::Beta::BetaMCPToolset, Anthropic::Models::Beta::BetaWaitTool20261101>] Body param: Definitions of tools that the model may use.
        #
        # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: Optional header to specify the beta version(s) you want to use.
        #
        # @param user_profile_id [String] Header param: The user profile ID to attribute this request to.
        #
        # @param workspace_id [String] Header param: Optional header to select the Workspace for this request.
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @raise [Anthropic::Models::AvailableToolsLimitExceededError]
        # @raise [Anthropic::Models::ClaudeCodeKeyCreatorNotMemberError]
        # @raise [Anthropic::Models::ClaudeCodeVersionTooOldError]
        # @raise [Anthropic::Models::CMEKKeyDisabledError]
        # @raise [Anthropic::Models::CMEKKeyNetworkBlockedError]
        # @raise [Anthropic::Models::CMEKNotApprovedError]
        # @raise [Anthropic::Models::CompactionBlockAmbiguousError]
        # @raise [Anthropic::Models::CompactionBlockMisplacedError]
        # @raise [Anthropic::Models::CompactionContentMismatchError]
        # @raise [Anthropic::Models::CompactionIncompleteTurnError]
        # @raise [Anthropic::Models::CompactionNothingToSummarizeError]
        # @raise [Anthropic::Models::CompactionSignatureInvalidError]
        # @raise [Anthropic::Models::CompactionTooManyToolReferencesError]
        # @raise [Anthropic::Models::CompactionToolChangesMismatchError]
        # @raise [Anthropic::Models::ImageDimensionsTooLargeError]
        # @raise [Anthropic::Models::InferenceGeoRequiredError]
        # @raise [Anthropic::Models::BetaMCPServerNameInvalidError]
        # @raise [Anthropic::Models::MediaDownloadFailedError]
        # @raise [Anthropic::Models::MediaProcessingFailedError]
        # @raise [Anthropic::Models::OrganizationOnHoldError]
        # @raise [Anthropic::Models::OrganizationURLFetchDisabledError]
        # @raise [Anthropic::Models::RequestBodyEncodingInvalidError]
        # @raise [Anthropic::Models::RequestBodyEncodingUnsupportedError]
        # @raise [Anthropic::Models::RequestJSONValuesLimitExceededError]
        # @raise [Anthropic::Models::Beta::BetaResumptionRequestChangedError]
        # @raise [Anthropic::Models::Beta::BetaResumptionTokenInvalidError]
        # @raise [Anthropic::Models::Beta::BetaResumptionTokenRequiredError]
        # @raise [Anthropic::Models::Beta::BetaResumptionTokenUnusableError]
        # @raise [Anthropic::Models::ThreadAlreadyContinuedError]
        # @raise [Anthropic::Models::ThreadContinueInFlightError]
        # @raise [Anthropic::Models::ThreadFingerprintMismatchError]
        # @raise [Anthropic::Models::ThreadUnsupportedRequestError]
        # @raise [Anthropic::Models::ToolNameConflictError]
        # @raise [Anthropic::Models::ToolReferenceUnresolvedError]
        # @raise [Anthropic::Models::UserProfileRequiredError]
        # @raise [Anthropic::Models::LinkedOrganizationBillingUnavailableError]
        # @raise [Anthropic::Models::LinkedOrganizationSpendLimitReachedError]
        # @raise [Anthropic::Models::LinkedBillingRequiredError]
        # @raise [Anthropic::Models::BetaOrganizationMCPServersDisabledError]
        # @raise [Anthropic::Models::OrganizationMediaURLsDisabledError]
        # @raise [Anthropic::Models::UserProfileBillingNotAuthorizedError]
        # @raise [Anthropic::Models::UserProfileNotBillableError]
        # @raise [Anthropic::Models::ThreadNotFoundError]
        # @raise [Anthropic::Models::SkillReadBlockedUndecryptableError]
        # @raise [Anthropic::Models::RequestBodyTooLargeAfterDecodingError]
        # @raise [Anthropic::Models::ContractSpendLimitReachedError]
        # @raise [Anthropic::Models::EnforcedSpendLimitReachedError]
        # @raise [Anthropic::Models::RampLimitExceededError]
        # @raise [Anthropic::Models::SchemaCompilationRateLimitExceededError]
        # @raise [Anthropic::Models::CMEKKeyUnreachableError]
        # @raise [Anthropic::Models::StorageNotReadyError]
        # @raise [Anthropic::Models::CompactionUnavailableError]
        # @raise [Anthropic::Models::Beta::BetaResumptionTokenCheckUnavailableError]
        #
        # @return [Anthropic::Models::Beta::BetaMessage]
        #
        # @see Anthropic::Models::Beta::MessageCreateParams
        def create(params)
          parsed, options = Anthropic::Beta::MessageCreateParams.dump_request(params)
          if parsed[:stream]
            message = "Please use `#stream` for the streaming use case."
            raise ArgumentError.new(message)
          end

          warn_thinking_enabled(parsed)

          tools, models = Anthropic::Helpers::Messages.distill_input_schema_models!(
            parsed,
            strict: nil,
            is_beta: true
          )

          unwrap = ->(raw) { Anthropic::Helpers::Messages.parse_input_schemas!(raw, tools:, models:) }

          if options.empty? && !@client.timeout_overridden?
            model = parsed[:model]&.to_sym
            max_tokens = parsed[:max_tokens].to_i
            timeout = @client.calculate_nonstreaming_timeout(
              max_tokens,
              Anthropic::Client::MODEL_NONSTREAMING_TOKENS[model]
            )
            options = {timeout: timeout}
          end

          header_params =
            {
              betas: "anthropic-beta",
              user_profile_id: "anthropic-user-profile-id",
              workspace_id: "anthropic-workspace-id"
            }
          @client.request(
            qualifiers: {beta: "true"},
            span_name: Anthropic::Internal::Tracing::SpanName::MESSAGES_CREATE,
            span_route: "/v1/messages",
            method: :post,
            path: "v1/messages",
            headers: parsed.slice(*header_params.keys).transform_keys(header_params),
            body: parsed.except(*header_params.keys),
            model: Anthropic::Beta::BetaMessage,
            unwrap: unwrap,
            options: options
          )
        end

        # See {Anthropic::Resources::Beta::Messages#create} for non-streaming counterpart.
        #
        # Send a structured list of input messages with text and/or image content, and the
        # model will generate the next message in the conversation.
        #
        # The Messages API can be used for either single queries or stateless multi-turn
        # conversations.
        #
        # Learn more about the Messages API in our
        # [user guide](https://platform.claude.com/docs/en/get-started)
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::MessageCreateParams} for more details.
        #
        # @overload stream_raw(max_tokens:, messages:, model:, billing_policy: nil, cache_control: nil, compaction: nil, container: nil, context_management: nil, diagnostics: nil, fallback_credit_token: nil, fallbacks: nil, inference_geo: nil, mcp_servers: nil, metadata: nil, output_config: nil, output_format: nil, resumption: nil, server_timeout_minutes: nil, service_tier: nil, speed: nil, stop_sequences: nil, system_: nil, thinking: nil, thread: nil, tool_choice: nil, tools: nil, betas: nil, user_profile_id: nil, workspace_id: nil, request_options: {})
        #
        # @param max_tokens [Integer] Body param: The maximum number of tokens to generate before stopping.
        #
        # @param messages [Array<Anthropic::Models::Beta::BetaUserMessageParam, Anthropic::Models::Beta::BetaAssistantMessageParam, Anthropic::Models::Beta::BetaSystemMessageParam>] Body param: Input messages.
        #
        # @param model [Symbol, String, Anthropic::Models::Model] Body param: The model that will complete your prompt.
        #
        # @param billing_policy [Anthropic::Models::Beta::BetaBillingPolicy, nil] Body param: Declares which organization is billed for this request.
        #
        # @param cache_control [Anthropic::Models::Beta::BetaCacheControlEphemeral, nil] Body param: Top-level cache control automatically applies a cache_control…
        #
        # @param compaction [Anthropic::Models::Beta::BetaCompactionConfig, nil] Body param: Compaction configuration.
        #
        # @param container [Anthropic::Models::Beta::BetaContainerParams, String, nil] Body param: Container identifier for reuse across requests.
        #
        # @param context_management [Anthropic::Models::Beta::BetaContextManagementConfig, nil] Body param: Context management configuration.
        #
        # @param diagnostics [Anthropic::Models::Beta::BetaDiagnosticsParam, nil] Body param: Request-level diagnostics.
        #
        # @param fallback_credit_token [Anthropic::Models::Beta::BetaFallbackCreditTokenParam, String, nil] Body param: The `fallback_credit_token` from a prior refusal's `stop_details`.
        #
        # @param fallbacks [Symbol, :default, Array<Anthropic::Models::Beta::BetaFallbackParam>, nil] Body param: Opt-in server-side retry on one or more substitute models when the…
        #
        # @param inference_geo [String, nil] Body param: Specifies the geographic region for inference processing.
        #
        # @param mcp_servers [Array<Anthropic::Models::Beta::BetaRequestMCPServerURLDefinition>] Body param: MCP servers to be utilized in this request
        #
        # @param metadata [Anthropic::Models::Beta::BetaMetadata] Body param: An object describing metadata about the request.
        #
        # @param output_config [Anthropic::Models::Beta::BetaOutputConfig] Body param: Configuration options for the model's output, such as the output…
        #
        # @param output_format [Anthropic::Models::Beta::BetaJSONOutputFormat, nil] Deprecated: Use `output_config.format` instead.
        #
        # @param resumption [Anthropic::Models::Beta::BetaResumptionEnabled, Anthropic::Models::Beta::BetaResumptionDisabled, nil] Body param: With `{"type": "enabled"}`, a response that stops at `max_tokens`…
        #
        # @param server_timeout_minutes [Integer, nil] Body param: How many minutes the server works on the request: an integer from…
        #
        # @param service_tier [Symbol, Anthropic::Models::Beta::MessageCreateParams::ServiceTier] Body param: Determines whether to use priority capacity (if available) or…
        #
        # @param speed [Symbol, Anthropic::Models::Beta::MessageCreateParams::Speed, nil] Body param: The inference speed mode for this request.
        #
        # @param stop_sequences [Array<String>] Body param: Custom text sequences that will cause the model to stop generating.
        #
        # @param system_ [String, Array<Anthropic::Models::Beta::BetaTextBlockParam>] Body param: System prompt.
        #
        # @param thinking [Anthropic::Models::Beta::BetaThinkingConfigEnabled, Anthropic::Models::Beta::BetaThinkingConfigDisabled, Anthropic::Models::Beta::BetaThinkingConfigBetweenTools, Anthropic::Models::Beta::BetaThinkingConfigAdaptive] Body param: Configuration for Claude's thinking.
        #
        # @param thread [Anthropic::Models::Beta::BetaThreadCreateParams, Anthropic::Models::Beta::BetaThreadContinueParams, nil] Body param: Server-held conversation state (a Thread).
        #
        # @param tool_choice [Anthropic::Models::Beta::BetaToolChoiceAuto, Anthropic::Models::Beta::BetaToolChoiceAny, Anthropic::Models::Beta::BetaToolChoiceTool, Anthropic::Models::Beta::BetaToolChoiceNone] Body param: How the model should use the provided tools.
        #
        # @param tools [Array<Anthropic::Models::Beta::BetaTool, Anthropic::Models::Beta::BetaToolBash20241022, Anthropic::Models::Beta::BetaToolBash20250124, Anthropic::Models::Beta::BetaCodeExecutionTool20250522, Anthropic::Models::Beta::BetaCodeExecutionTool20250825, Anthropic::Models::Beta::BetaCodeExecutionTool20260120, Anthropic::Models::Beta::BetaCodeExecutionTool20260521, Anthropic::Models::Beta::BetaBrowserToolset20260801, Anthropic::Models::Beta::BetaToolComputerUse20241022, Anthropic::Models::Beta::BetaMemoryTool20250818, Anthropic::Models::Beta::BetaToolComputerUse20250124, Anthropic::Models::Beta::BetaToolTextEditor20241022, Anthropic::Models::Beta::BetaToolComputerUse20251124, Anthropic::Models::Beta::BetaComputerToolset20260801, Anthropic::Models::Beta::BetaToolTextEditor20250124, Anthropic::Models::Beta::BetaToolTextEditor20250429, Anthropic::Models::Beta::BetaToolTextEditor20250728, Anthropic::Models::Beta::BetaWebSearchTool20250305, Anthropic::Models::Beta::BetaWebFetchTool20250910, Anthropic::Models::Beta::BetaWebSearchTool20260209, Anthropic::Models::Beta::BetaWebFetchTool20260209, Anthropic::Models::Beta::BetaWebFetchTool20260309, Anthropic::Models::Beta::BetaWebSearchTool20260318, Anthropic::Models::Beta::BetaWebFetchTool20260318, Anthropic::Models::Beta::BetaAdvisorTool20260301, Anthropic::Models::Beta::BetaToolSearchToolBm25_20251119, Anthropic::Models::Beta::BetaToolSearchToolRegex20251119, Anthropic::Models::Beta::BetaMCPToolset, Anthropic::Models::Beta::BetaWaitTool20261101>] Body param: Definitions of tools that the model may use.
        #
        # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: Optional header to specify the beta version(s) you want to use.
        #
        # @param user_profile_id [String] Header param: The user profile ID to attribute this request to.
        #
        # @param workspace_id [String] Header param: Optional header to select the Workspace for this request.
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @raise [Anthropic::Models::AvailableToolsLimitExceededError]
        # @raise [Anthropic::Models::ClaudeCodeKeyCreatorNotMemberError]
        # @raise [Anthropic::Models::ClaudeCodeVersionTooOldError]
        # @raise [Anthropic::Models::CMEKKeyDisabledError]
        # @raise [Anthropic::Models::CMEKKeyNetworkBlockedError]
        # @raise [Anthropic::Models::CMEKNotApprovedError]
        # @raise [Anthropic::Models::CompactionBlockAmbiguousError]
        # @raise [Anthropic::Models::CompactionBlockMisplacedError]
        # @raise [Anthropic::Models::CompactionContentMismatchError]
        # @raise [Anthropic::Models::CompactionIncompleteTurnError]
        # @raise [Anthropic::Models::CompactionNothingToSummarizeError]
        # @raise [Anthropic::Models::CompactionSignatureInvalidError]
        # @raise [Anthropic::Models::CompactionTooManyToolReferencesError]
        # @raise [Anthropic::Models::CompactionToolChangesMismatchError]
        # @raise [Anthropic::Models::ImageDimensionsTooLargeError]
        # @raise [Anthropic::Models::InferenceGeoRequiredError]
        # @raise [Anthropic::Models::BetaMCPServerNameInvalidError]
        # @raise [Anthropic::Models::MediaDownloadFailedError]
        # @raise [Anthropic::Models::MediaProcessingFailedError]
        # @raise [Anthropic::Models::OrganizationOnHoldError]
        # @raise [Anthropic::Models::OrganizationURLFetchDisabledError]
        # @raise [Anthropic::Models::RequestBodyEncodingInvalidError]
        # @raise [Anthropic::Models::RequestBodyEncodingUnsupportedError]
        # @raise [Anthropic::Models::RequestJSONValuesLimitExceededError]
        # @raise [Anthropic::Models::Beta::BetaResumptionRequestChangedError]
        # @raise [Anthropic::Models::Beta::BetaResumptionTokenInvalidError]
        # @raise [Anthropic::Models::Beta::BetaResumptionTokenRequiredError]
        # @raise [Anthropic::Models::Beta::BetaResumptionTokenUnusableError]
        # @raise [Anthropic::Models::ThreadAlreadyContinuedError]
        # @raise [Anthropic::Models::ThreadContinueInFlightError]
        # @raise [Anthropic::Models::ThreadFingerprintMismatchError]
        # @raise [Anthropic::Models::ThreadUnsupportedRequestError]
        # @raise [Anthropic::Models::ToolNameConflictError]
        # @raise [Anthropic::Models::ToolReferenceUnresolvedError]
        # @raise [Anthropic::Models::UserProfileRequiredError]
        # @raise [Anthropic::Models::LinkedOrganizationBillingUnavailableError]
        # @raise [Anthropic::Models::LinkedOrganizationSpendLimitReachedError]
        # @raise [Anthropic::Models::LinkedBillingRequiredError]
        # @raise [Anthropic::Models::BetaOrganizationMCPServersDisabledError]
        # @raise [Anthropic::Models::OrganizationMediaURLsDisabledError]
        # @raise [Anthropic::Models::UserProfileBillingNotAuthorizedError]
        # @raise [Anthropic::Models::UserProfileNotBillableError]
        # @raise [Anthropic::Models::ThreadNotFoundError]
        # @raise [Anthropic::Models::SkillReadBlockedUndecryptableError]
        # @raise [Anthropic::Models::RequestBodyTooLargeAfterDecodingError]
        # @raise [Anthropic::Models::ContractSpendLimitReachedError]
        # @raise [Anthropic::Models::EnforcedSpendLimitReachedError]
        # @raise [Anthropic::Models::RampLimitExceededError]
        # @raise [Anthropic::Models::SchemaCompilationRateLimitExceededError]
        # @raise [Anthropic::Models::CMEKKeyUnreachableError]
        # @raise [Anthropic::Models::StorageNotReadyError]
        # @raise [Anthropic::Models::CompactionUnavailableError]
        # @raise [Anthropic::Models::Beta::BetaResumptionTokenCheckUnavailableError]
        #
        # @return [Anthropic::Internal::Type::BaseStream<Anthropic::Models::Beta::BetaRawMessageStartEvent, Anthropic::Models::Beta::BetaRawMessageDeltaEvent, Anthropic::Models::Beta::BetaRawMessageStopEvent, Anthropic::Models::Beta::BetaRawContentBlockStartEvent, Anthropic::Models::Beta::BetaRawContentBlockDeltaEvent, Anthropic::Models::Beta::BetaRawContentBlockStopEvent>]
        #
        # @see Anthropic::Models::Beta::MessageCreateParams
        def stream_raw(params)
          parsed, options = Anthropic::Beta::MessageCreateParams.dump_request(params)
          unless parsed.fetch(:stream, true)
            message = "Please use `#create` for the non-streaming use case."
            raise ArgumentError.new(message)
          end
          parsed.store(:stream, true)

          warn_thinking_enabled(parsed)

          Anthropic::Helpers::Messages.distill_input_schema_models!(parsed, strict: nil, is_beta: true)

          header_params =
            {
              betas: "anthropic-beta",
              user_profile_id: "anthropic-user-profile-id",
              workspace_id: "anthropic-workspace-id"
            }
          @client.request(
            qualifiers: {beta: "true"},
            span_name: Anthropic::Internal::Tracing::SpanName::MESSAGES_CREATE,
            span_route: "/v1/messages",
            method: :post,
            path: "v1/messages",
            headers: stream_headers(
              "accept" => "text/event-stream",
              "accept-encoding" => "identity",
              **parsed.slice(*header_params.keys)
            ).transform_keys(header_params),
            body: parsed.except(*header_params.keys),
            stream: Anthropic::Internal::Stream,
            model: Anthropic::Beta::BetaRawMessageStreamEvent,
            options: options
          )
        end

        # Count the number of tokens in a Message.
        #
        # The Token Count API can be used to count the number of tokens in a Message,
        # including tools, images, and documents, without creating it.
        #
        # Learn more about token counting in our
        # [user guide](https://platform.claude.com/docs/en/build-with-claude/token-counting)
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::MessageCountTokensParams} for more details.
        #
        # @overload count_tokens(messages:, model:, billing_policy: nil, cache_control: nil, compaction: nil, context_management: nil, mcp_servers: nil, output_config: nil, output_format: nil, resumption: nil, speed: nil, system_: nil, thinking: nil, tool_choice: nil, tools: nil, betas: nil, user_profile_id: nil, workspace_id: nil, request_options: {})
        #
        # @param messages [Array<Anthropic::Models::Beta::BetaUserMessageParam, Anthropic::Models::Beta::BetaAssistantMessageParam, Anthropic::Models::Beta::BetaSystemMessageParam>] Body param: Input messages.
        #
        # @param model [Symbol, String, Anthropic::Models::Model] Body param: The model that will complete your prompt.
        #
        # @param billing_policy [Anthropic::Models::Beta::BetaBillingPolicy, nil] Body param: Declares which organization is billed when this body is sent to…
        #
        # @param cache_control [Anthropic::Models::Beta::BetaCacheControlEphemeral, nil] Body param: Top-level cache control automatically applies a cache_control…
        #
        # @param compaction [Anthropic::Models::Beta::BetaCompactionConfig, nil] Body param: Compaction configuration.
        #
        # @param context_management [Anthropic::Models::Beta::BetaContextManagementConfig, nil] Body param: Context management configuration.
        #
        # @param mcp_servers [Array<Anthropic::Models::Beta::BetaRequestMCPServerURLDefinition>] Body param: MCP servers to be utilized in this request
        #
        # @param output_config [Anthropic::Models::Beta::BetaOutputConfig] Body param: Configuration options for the model's output, such as the output…
        #
        # @param output_format [Anthropic::Models::Beta::BetaJSONOutputFormat, nil] Deprecated: Use `output_config.format` instead.
        #
        # @param resumption [Anthropic::Models::Beta::BetaResumptionEnabled, Anthropic::Models::Beta::BetaResumptionDisabled, nil] Body param: Accepted here so that you can count the request that continues a…
        #
        # @param speed [Symbol, Anthropic::Models::Beta::MessageCountTokensParams::Speed, nil] Body param: The inference speed mode for this request.
        #
        # @param system_ [String, Array<Anthropic::Models::Beta::BetaTextBlockParam>] Body param: System prompt.
        #
        # @param thinking [Anthropic::Models::Beta::BetaThinkingConfigEnabled, Anthropic::Models::Beta::BetaThinkingConfigDisabled, Anthropic::Models::Beta::BetaThinkingConfigBetweenTools, Anthropic::Models::Beta::BetaThinkingConfigAdaptive] Body param: Configuration for Claude's thinking.
        #
        # @param tool_choice [Anthropic::Models::Beta::BetaToolChoiceAuto, Anthropic::Models::Beta::BetaToolChoiceAny, Anthropic::Models::Beta::BetaToolChoiceTool, Anthropic::Models::Beta::BetaToolChoiceNone] Body param: How the model should use the provided tools.
        #
        # @param tools [Array<Anthropic::Models::Beta::BetaTool, Anthropic::Models::Beta::BetaToolBash20241022, Anthropic::Models::Beta::BetaToolBash20250124, Anthropic::Models::Beta::BetaCodeExecutionTool20250522, Anthropic::Models::Beta::BetaCodeExecutionTool20250825, Anthropic::Models::Beta::BetaCodeExecutionTool20260120, Anthropic::Models::Beta::BetaCodeExecutionTool20260521, Anthropic::Models::Beta::BetaBrowserToolset20260801, Anthropic::Models::Beta::BetaToolComputerUse20241022, Anthropic::Models::Beta::BetaMemoryTool20250818, Anthropic::Models::Beta::BetaToolComputerUse20250124, Anthropic::Models::Beta::BetaToolTextEditor20241022, Anthropic::Models::Beta::BetaToolComputerUse20251124, Anthropic::Models::Beta::BetaComputerToolset20260801, Anthropic::Models::Beta::BetaToolTextEditor20250124, Anthropic::Models::Beta::BetaToolTextEditor20250429, Anthropic::Models::Beta::BetaToolTextEditor20250728, Anthropic::Models::Beta::BetaWebSearchTool20250305, Anthropic::Models::Beta::BetaWebFetchTool20250910, Anthropic::Models::Beta::BetaWebSearchTool20260209, Anthropic::Models::Beta::BetaWebFetchTool20260209, Anthropic::Models::Beta::BetaWebFetchTool20260309, Anthropic::Models::Beta::BetaWebSearchTool20260318, Anthropic::Models::Beta::BetaWebFetchTool20260318, Anthropic::Models::Beta::BetaAdvisorTool20260301, Anthropic::Models::Beta::BetaToolSearchToolBm25_20251119, Anthropic::Models::Beta::BetaToolSearchToolRegex20251119, Anthropic::Models::Beta::BetaMCPToolset, Anthropic::Models::Beta::BetaWaitTool20261101>] Body param: Definitions of tools that the model may use.
        #
        # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: Optional header to specify the beta version(s) you want to use.
        #
        # @param user_profile_id [String] Header param: The user profile ID to attribute this request to.
        #
        # @param workspace_id [String] Header param: Optional header to select the Workspace for this request.
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @raise [Anthropic::Models::AvailableToolsLimitExceededError]
        # @raise [Anthropic::Models::ClaudeCodeKeyCreatorNotMemberError]
        # @raise [Anthropic::Models::CompactionBlockAmbiguousError]
        # @raise [Anthropic::Models::CompactionBlockMisplacedError]
        # @raise [Anthropic::Models::CompactionContentMismatchError]
        # @raise [Anthropic::Models::CompactionNothingToSummarizeError]
        # @raise [Anthropic::Models::CompactionSignatureInvalidError]
        # @raise [Anthropic::Models::CompactionToolChangesMismatchError]
        # @raise [Anthropic::Models::DocumentTextLimitExceededError]
        # @raise [Anthropic::Models::BetaMCPServerNameInvalidError]
        # @raise [Anthropic::Models::MediaProcessingFailedError]
        # @raise [Anthropic::Models::OrganizationOnHoldError]
        # @raise [Anthropic::Models::OrganizationURLFetchDisabledError]
        # @raise [Anthropic::Models::RequestBodyEncodingInvalidError]
        # @raise [Anthropic::Models::RequestBodyEncodingUnsupportedError]
        # @raise [Anthropic::Models::RequestJSONValuesLimitExceededError]
        # @raise [Anthropic::Models::Beta::BetaResumptionRequestChangedError]
        # @raise [Anthropic::Models::Beta::BetaResumptionTokenInvalidError]
        # @raise [Anthropic::Models::Beta::BetaResumptionTokenRequiredError]
        # @raise [Anthropic::Models::Beta::BetaResumptionTokenUnusableError]
        # @raise [Anthropic::Models::ToolNameConflictError]
        # @raise [Anthropic::Models::ToolReferenceUnresolvedError]
        # @raise [Anthropic::Models::BetaOrganizationMCPServersDisabledError]
        # @raise [Anthropic::Models::OrganizationMediaURLsDisabledError]
        # @raise [Anthropic::Models::RequestBodyTooLargeAfterDecodingError]
        # @raise [Anthropic::Models::EnforcedSpendLimitReachedError]
        # @raise [Anthropic::Models::CompactionUnavailableError]
        # @raise [Anthropic::Models::Beta::BetaResumptionTokenCheckUnavailableError]
        #
        # @return [Anthropic::Models::Beta::BetaMessageTokensCount]
        #
        # @see Anthropic::Models::Beta::MessageCountTokensParams
        def count_tokens(params)
          parsed, options = Anthropic::Beta::MessageCountTokensParams.dump_request(params)
          Anthropic::Helpers::Messages.distill_input_schema_models!(parsed, strict: nil, is_beta: true)

          header_params =
            {
              betas: "anthropic-beta",
              user_profile_id: "anthropic-user-profile-id",
              workspace_id: "anthropic-workspace-id"
            }
          @client.request(
            qualifiers: {beta: "true"},
            span_name: Anthropic::Internal::Tracing::SpanName::MESSAGES_COUNT_TOKENS,
            span_route: "/v1/messages/count_tokens",
            method: :post,
            path: "v1/messages/count_tokens",
            headers: parsed.slice(*header_params.keys).transform_keys(header_params),
            body: parsed.except(*header_params.keys),
            model: Anthropic::Beta::BetaMessageTokensCount,
            options: options
          )
        end

        # Streams a message through a MessageStream, which accumulates the streamed events
        # and parses tool inputs and structured output.
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::MessageCreateParams} for more details.
        #
        # @overload stream(max_tokens:, messages:, model:, billing_policy: nil, cache_control: nil, compaction: nil, container: nil, context_management: nil, diagnostics: nil, fallback_credit_token: nil, fallbacks: nil, inference_geo: nil, mcp_servers: nil, metadata: nil, output_config: nil, output_format: nil, resumption: nil, server_timeout_minutes: nil, service_tier: nil, speed: nil, stop_sequences: nil, system_: nil, thinking: nil, thread: nil, tool_choice: nil, tools: nil, betas: nil, user_profile_id: nil, workspace_id: nil, request_options: {})
        #
        # @param max_tokens [Integer] Body param: The maximum number of tokens to generate before stopping.
        #
        # @param messages [Array<Anthropic::Models::Beta::BetaUserMessageParam, Anthropic::Models::Beta::BetaAssistantMessageParam, Anthropic::Models::Beta::BetaSystemMessageParam>] Body param: Input messages.
        #
        # @param model [Symbol, String, Anthropic::Models::Model] Body param: The model that will complete your prompt.
        #
        # @param billing_policy [Anthropic::Models::Beta::BetaBillingPolicy, nil] Body param: Declares which organization is billed for this request.
        #
        # @param cache_control [Anthropic::Models::Beta::BetaCacheControlEphemeral, nil] Body param: Top-level cache control automatically applies a cache_control…
        #
        # @param compaction [Anthropic::Models::Beta::BetaCompactionConfig, nil] Body param: Compaction configuration.
        #
        # @param container [Anthropic::Models::Beta::BetaContainerParams, String, nil] Body param: Container identifier for reuse across requests.
        #
        # @param context_management [Anthropic::Models::Beta::BetaContextManagementConfig, nil] Body param: Context management configuration.
        #
        # @param diagnostics [Anthropic::Models::Beta::BetaDiagnosticsParam, nil] Body param: Request-level diagnostics.
        #
        # @param fallback_credit_token [Anthropic::Models::Beta::BetaFallbackCreditTokenParam, String, nil] Body param: The `fallback_credit_token` from a prior refusal's `stop_details`.
        #
        # @param fallbacks [Symbol, :default, Array<Anthropic::Models::Beta::BetaFallbackParam>, nil] Body param: Opt-in server-side retry on one or more substitute models when the…
        #
        # @param inference_geo [String, nil] Body param: Specifies the geographic region for inference processing.
        #
        # @param mcp_servers [Array<Anthropic::Models::Beta::BetaRequestMCPServerURLDefinition>] Body param: MCP servers to be utilized in this request
        #
        # @param metadata [Anthropic::Models::Beta::BetaMetadata] Body param: An object describing metadata about the request.
        #
        # @param output_config [Anthropic::Models::Beta::BetaOutputConfig] Body param: Configuration options for the model's output, such as the output…
        #
        # @param output_format [Anthropic::Models::Beta::BetaJSONOutputFormat, nil] Deprecated: Use `output_config.format` instead.
        #
        # @param resumption [Anthropic::Models::Beta::BetaResumptionEnabled, Anthropic::Models::Beta::BetaResumptionDisabled, nil] Body param: With `{"type": "enabled"}`, a response that stops at `max_tokens`…
        #
        # @param server_timeout_minutes [Integer, nil] Body param: How many minutes the server works on the request: an integer from…
        #
        # @param service_tier [Symbol, Anthropic::Models::Beta::MessageCreateParams::ServiceTier] Body param: Determines whether to use priority capacity (if available) or…
        #
        # @param speed [Symbol, Anthropic::Models::Beta::MessageCreateParams::Speed, nil] Body param: The inference speed mode for this request.
        #
        # @param stop_sequences [Array<String>] Body param: Custom text sequences that will cause the model to stop generating.
        #
        # @param system_ [String, Array<Anthropic::Models::Beta::BetaTextBlockParam>] Body param: System prompt.
        #
        # @param thinking [Anthropic::Models::Beta::BetaThinkingConfigEnabled, Anthropic::Models::Beta::BetaThinkingConfigDisabled, Anthropic::Models::Beta::BetaThinkingConfigBetweenTools, Anthropic::Models::Beta::BetaThinkingConfigAdaptive] Body param: Configuration for Claude's thinking.
        #
        # @param thread [Anthropic::Models::Beta::BetaThreadCreateParams, Anthropic::Models::Beta::BetaThreadContinueParams, nil] Body param: Server-held conversation state (a Thread).
        #
        # @param tool_choice [Anthropic::Models::Beta::BetaToolChoiceAuto, Anthropic::Models::Beta::BetaToolChoiceAny, Anthropic::Models::Beta::BetaToolChoiceTool, Anthropic::Models::Beta::BetaToolChoiceNone] Body param: How the model should use the provided tools.
        #
        # @param tools [Array<Anthropic::Models::Beta::BetaTool, Anthropic::Models::Beta::BetaToolBash20241022, Anthropic::Models::Beta::BetaToolBash20250124, Anthropic::Models::Beta::BetaCodeExecutionTool20250522, Anthropic::Models::Beta::BetaCodeExecutionTool20250825, Anthropic::Models::Beta::BetaCodeExecutionTool20260120, Anthropic::Models::Beta::BetaCodeExecutionTool20260521, Anthropic::Models::Beta::BetaBrowserToolset20260801, Anthropic::Models::Beta::BetaToolComputerUse20241022, Anthropic::Models::Beta::BetaMemoryTool20250818, Anthropic::Models::Beta::BetaToolComputerUse20250124, Anthropic::Models::Beta::BetaToolTextEditor20241022, Anthropic::Models::Beta::BetaToolComputerUse20251124, Anthropic::Models::Beta::BetaComputerToolset20260801, Anthropic::Models::Beta::BetaToolTextEditor20250124, Anthropic::Models::Beta::BetaToolTextEditor20250429, Anthropic::Models::Beta::BetaToolTextEditor20250728, Anthropic::Models::Beta::BetaWebSearchTool20250305, Anthropic::Models::Beta::BetaWebFetchTool20250910, Anthropic::Models::Beta::BetaWebSearchTool20260209, Anthropic::Models::Beta::BetaWebFetchTool20260209, Anthropic::Models::Beta::BetaWebFetchTool20260309, Anthropic::Models::Beta::BetaWebSearchTool20260318, Anthropic::Models::Beta::BetaWebFetchTool20260318, Anthropic::Models::Beta::BetaAdvisorTool20260301, Anthropic::Models::Beta::BetaToolSearchToolBm25_20251119, Anthropic::Models::Beta::BetaToolSearchToolRegex20251119, Anthropic::Models::Beta::BetaMCPToolset, Anthropic::Models::Beta::BetaWaitTool20261101>] Body param: Definitions of tools that the model may use.
        #
        # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: Optional header to specify the beta version(s) you want to use.
        #
        # @param user_profile_id [String] Header param: The user profile ID to attribute this request to.
        #
        # @param workspace_id [String] Header param: Optional header to select the Workspace for this request.
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @raise [Anthropic::Models::AvailableToolsLimitExceededError]
        # @raise [Anthropic::Models::ClaudeCodeKeyCreatorNotMemberError]
        # @raise [Anthropic::Models::ClaudeCodeVersionTooOldError]
        # @raise [Anthropic::Models::CMEKKeyDisabledError]
        # @raise [Anthropic::Models::CMEKKeyNetworkBlockedError]
        # @raise [Anthropic::Models::CMEKNotApprovedError]
        # @raise [Anthropic::Models::CompactionBlockAmbiguousError]
        # @raise [Anthropic::Models::CompactionBlockMisplacedError]
        # @raise [Anthropic::Models::CompactionContentMismatchError]
        # @raise [Anthropic::Models::CompactionIncompleteTurnError]
        # @raise [Anthropic::Models::CompactionNothingToSummarizeError]
        # @raise [Anthropic::Models::CompactionSignatureInvalidError]
        # @raise [Anthropic::Models::CompactionTooManyToolReferencesError]
        # @raise [Anthropic::Models::CompactionToolChangesMismatchError]
        # @raise [Anthropic::Models::ImageDimensionsTooLargeError]
        # @raise [Anthropic::Models::InferenceGeoRequiredError]
        # @raise [Anthropic::Models::BetaMCPServerNameInvalidError]
        # @raise [Anthropic::Models::MediaDownloadFailedError]
        # @raise [Anthropic::Models::MediaProcessingFailedError]
        # @raise [Anthropic::Models::OrganizationOnHoldError]
        # @raise [Anthropic::Models::OrganizationURLFetchDisabledError]
        # @raise [Anthropic::Models::RequestBodyEncodingInvalidError]
        # @raise [Anthropic::Models::RequestBodyEncodingUnsupportedError]
        # @raise [Anthropic::Models::RequestJSONValuesLimitExceededError]
        # @raise [Anthropic::Models::Beta::BetaResumptionRequestChangedError]
        # @raise [Anthropic::Models::Beta::BetaResumptionTokenInvalidError]
        # @raise [Anthropic::Models::Beta::BetaResumptionTokenRequiredError]
        # @raise [Anthropic::Models::Beta::BetaResumptionTokenUnusableError]
        # @raise [Anthropic::Models::ThreadAlreadyContinuedError]
        # @raise [Anthropic::Models::ThreadContinueInFlightError]
        # @raise [Anthropic::Models::ThreadFingerprintMismatchError]
        # @raise [Anthropic::Models::ThreadUnsupportedRequestError]
        # @raise [Anthropic::Models::ToolNameConflictError]
        # @raise [Anthropic::Models::ToolReferenceUnresolvedError]
        # @raise [Anthropic::Models::UserProfileRequiredError]
        # @raise [Anthropic::Models::LinkedOrganizationBillingUnavailableError]
        # @raise [Anthropic::Models::LinkedOrganizationSpendLimitReachedError]
        # @raise [Anthropic::Models::LinkedBillingRequiredError]
        # @raise [Anthropic::Models::BetaOrganizationMCPServersDisabledError]
        # @raise [Anthropic::Models::OrganizationMediaURLsDisabledError]
        # @raise [Anthropic::Models::UserProfileBillingNotAuthorizedError]
        # @raise [Anthropic::Models::UserProfileNotBillableError]
        # @raise [Anthropic::Models::ThreadNotFoundError]
        # @raise [Anthropic::Models::SkillReadBlockedUndecryptableError]
        # @raise [Anthropic::Models::RequestBodyTooLargeAfterDecodingError]
        # @raise [Anthropic::Models::ContractSpendLimitReachedError]
        # @raise [Anthropic::Models::EnforcedSpendLimitReachedError]
        # @raise [Anthropic::Models::RampLimitExceededError]
        # @raise [Anthropic::Models::SchemaCompilationRateLimitExceededError]
        # @raise [Anthropic::Models::CMEKKeyUnreachableError]
        # @raise [Anthropic::Models::StorageNotReadyError]
        # @raise [Anthropic::Models::CompactionUnavailableError]
        # @raise [Anthropic::Models::Beta::BetaResumptionTokenCheckUnavailableError]
        #
        # @return [Anthropic::Helpers::Streaming::MessageStream]
        def stream(params)
          parsed = Anthropic::Models::Beta::MessageCreateParams.dump_request(params).first
          tools, models = Anthropic::Helpers::Messages.distill_input_schema_models!(
            parsed,
            strict: nil,
            is_beta: true
          )
          Anthropic::Streaming::MessageStream.new(raw_stream: stream_raw(params), tools:, models:)
        end

        # Runs the tool calls of a conversation until the model gives its final reply.
        # Requests are sent, and API errors raised, only once the returned runner runs.
        #
        # The runner runs the calls to each `Anthropic::BaseTool` in `tools`, and only
        # sends the other definitions.
        #
        # The runner sends its requests on a message thread, so that each request after
        # the first carries only the messages that are new. Pass `thread: false` to send
        # the whole history with every request instead.
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::MessageCreateParams} for more details.
        #
        # @overload tool_runner(max_tokens:, messages:, model:, billing_policy: nil, cache_control: nil, container: nil, context_management: nil, diagnostics: nil, fallback_credit_token: nil, fallbacks: nil, inference_geo: nil, mcp_servers: nil, metadata: nil, output_config: nil, output_format: nil, resumption: nil, server_timeout_minutes: nil, service_tier: nil, speed: nil, stop_sequences: nil, system_: nil, thinking: nil, tool_choice: nil, tools: nil, betas: nil, user_profile_id: nil, workspace_id: nil, max_iterations: nil, thread: nil, request_options: {})
        #
        # @param max_tokens [Integer] Body param: The maximum number of tokens to generate before stopping.
        #
        # @param messages [Array<Anthropic::Models::Beta::BetaUserMessageParam, Anthropic::Models::Beta::BetaAssistantMessageParam, Anthropic::Models::Beta::BetaSystemMessageParam>] Body param: Input messages.
        #
        # @param model [Symbol, String, Anthropic::Models::Model] Body param: The model that will complete your prompt.
        #
        # @param billing_policy [Anthropic::Models::Beta::BetaBillingPolicy, nil] Body param: Declares which organization is billed for this request.
        #
        # @param cache_control [Anthropic::Models::Beta::BetaCacheControlEphemeral, nil] Body param: Top-level cache control automatically applies a cache_control…
        #
        # @param container [Anthropic::Models::Beta::BetaContainerParams, String, nil] Body param: Container identifier for reuse across requests.
        #
        # @param context_management [Anthropic::Models::Beta::BetaContextManagementConfig, nil] Body param: Context management configuration.
        #
        # @param diagnostics [Anthropic::Models::Beta::BetaDiagnosticsParam, nil] Body param: Request-level diagnostics.
        #
        # @param fallback_credit_token [Anthropic::Models::Beta::BetaFallbackCreditTokenParam, String, nil] Body param: The `fallback_credit_token` from a prior refusal's `stop_details`.
        #
        # @param fallbacks [Symbol, :default, Array<Anthropic::Models::Beta::BetaFallbackParam>, nil] Body param: Opt-in server-side retry on one or more substitute models when the…
        #
        # @param inference_geo [String, nil] Body param: Specifies the geographic region for inference processing.
        #
        # @param mcp_servers [Array<Anthropic::Models::Beta::BetaRequestMCPServerURLDefinition>] Body param: MCP servers to be utilized in this request
        #
        # @param metadata [Anthropic::Models::Beta::BetaMetadata] Body param: An object describing metadata about the request.
        #
        # @param output_config [Anthropic::Models::Beta::BetaOutputConfig] Body param: Configuration options for the model's output, such as the output…
        #
        # @param output_format [Anthropic::Models::Beta::BetaJSONOutputFormat, nil] Deprecated: Use `output_config.format` instead.
        #
        # @param resumption [Anthropic::Models::Beta::BetaResumptionEnabled, Anthropic::Models::Beta::BetaResumptionDisabled, nil] Body param: With `{"type": "enabled"}`, a response that stops at `max_tokens`…
        #
        # @param server_timeout_minutes [Integer, nil] Body param: How many minutes the server works on the request: an integer from…
        #
        # @param service_tier [Symbol, Anthropic::Models::Beta::MessageCreateParams::ServiceTier] Body param: Determines whether to use priority capacity (if available) or…
        #
        # @param speed [Symbol, Anthropic::Models::Beta::MessageCreateParams::Speed, nil] Body param: The inference speed mode for this request.
        #
        # @param stop_sequences [Array<String>] Body param: Custom text sequences that will cause the model to stop generating.
        #
        # @param system_ [String, Array<Anthropic::Models::Beta::BetaTextBlockParam>] Body param: System prompt.
        #
        # @param thinking [Anthropic::Models::Beta::BetaThinkingConfigEnabled, Anthropic::Models::Beta::BetaThinkingConfigDisabled, Anthropic::Models::Beta::BetaThinkingConfigBetweenTools, Anthropic::Models::Beta::BetaThinkingConfigAdaptive] Body param: Configuration for Claude's thinking.
        #
        # @param tool_choice [Anthropic::Models::Beta::BetaToolChoiceAuto, Anthropic::Models::Beta::BetaToolChoiceAny, Anthropic::Models::Beta::BetaToolChoiceTool, Anthropic::Models::Beta::BetaToolChoiceNone] Body param: How the model should use the provided tools.
        #
        # @param tools [Array<Anthropic::Helpers::Tools::BaseTool, Anthropic::Models::Beta::BetaTool, Anthropic::Models::Beta::BetaToolBash20241022, Anthropic::Models::Beta::BetaToolBash20250124, Anthropic::Models::Beta::BetaCodeExecutionTool20250522, Anthropic::Models::Beta::BetaCodeExecutionTool20250825, Anthropic::Models::Beta::BetaCodeExecutionTool20260120, Anthropic::Models::Beta::BetaCodeExecutionTool20260521, Anthropic::Models::Beta::BetaBrowserToolset20260801, Anthropic::Models::Beta::BetaToolComputerUse20241022, Anthropic::Models::Beta::BetaMemoryTool20250818, Anthropic::Models::Beta::BetaToolComputerUse20250124, Anthropic::Models::Beta::BetaToolTextEditor20241022, Anthropic::Models::Beta::BetaToolComputerUse20251124, Anthropic::Models::Beta::BetaComputerToolset20260801, Anthropic::Models::Beta::BetaToolTextEditor20250124, Anthropic::Models::Beta::BetaToolTextEditor20250429, Anthropic::Models::Beta::BetaToolTextEditor20250728, Anthropic::Models::Beta::BetaWebSearchTool20250305, Anthropic::Models::Beta::BetaWebFetchTool20250910, Anthropic::Models::Beta::BetaWebSearchTool20260209, Anthropic::Models::Beta::BetaWebFetchTool20260209, Anthropic::Models::Beta::BetaWebFetchTool20260309, Anthropic::Models::Beta::BetaWebSearchTool20260318, Anthropic::Models::Beta::BetaWebFetchTool20260318, Anthropic::Models::Beta::BetaAdvisorTool20260301, Anthropic::Models::Beta::BetaToolSearchToolBm25_20251119, Anthropic::Models::Beta::BetaToolSearchToolRegex20251119, Anthropic::Models::Beta::BetaMCPToolset, Anthropic::Models::Beta::BetaWaitTool20261101>] Body param: Definitions of tools that the model may use.
        #
        # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: Optional header to specify the beta version(s) you want to use.
        #
        # @param user_profile_id [String] Header param: The user profile ID to attribute this request to.
        #
        # @param workspace_id [String] Header param: Optional header to select the Workspace for this request.
        #
        # @param max_iterations [Integer, nil] The most requests the runner sends before it stops. No limit when `nil`.
        #
        # @param thread [FalseClass, nil] Pass `false` to turn off the message thread, or `nil` to leave it on.
        #
        # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @raise [Anthropic::Models::AvailableToolsLimitExceededError]
        # @raise [Anthropic::Models::ClaudeCodeKeyCreatorNotMemberError]
        # @raise [Anthropic::Models::ClaudeCodeVersionTooOldError]
        # @raise [Anthropic::Models::CMEKKeyDisabledError]
        # @raise [Anthropic::Models::CMEKKeyNetworkBlockedError]
        # @raise [Anthropic::Models::CMEKNotApprovedError]
        # @raise [Anthropic::Models::CompactionBlockAmbiguousError]
        # @raise [Anthropic::Models::CompactionBlockMisplacedError]
        # @raise [Anthropic::Models::CompactionContentMismatchError]
        # @raise [Anthropic::Models::CompactionIncompleteTurnError]
        # @raise [Anthropic::Models::CompactionNothingToSummarizeError]
        # @raise [Anthropic::Models::CompactionSignatureInvalidError]
        # @raise [Anthropic::Models::CompactionTooManyToolReferencesError]
        # @raise [Anthropic::Models::CompactionToolChangesMismatchError]
        # @raise [Anthropic::Models::ImageDimensionsTooLargeError]
        # @raise [Anthropic::Models::InferenceGeoRequiredError]
        # @raise [Anthropic::Models::BetaMCPServerNameInvalidError]
        # @raise [Anthropic::Models::MediaDownloadFailedError]
        # @raise [Anthropic::Models::MediaProcessingFailedError]
        # @raise [Anthropic::Models::OrganizationOnHoldError]
        # @raise [Anthropic::Models::OrganizationURLFetchDisabledError]
        # @raise [Anthropic::Models::RequestBodyEncodingInvalidError]
        # @raise [Anthropic::Models::RequestBodyEncodingUnsupportedError]
        # @raise [Anthropic::Models::RequestJSONValuesLimitExceededError]
        # @raise [Anthropic::Models::Beta::BetaResumptionRequestChangedError]
        # @raise [Anthropic::Models::Beta::BetaResumptionTokenInvalidError]
        # @raise [Anthropic::Models::Beta::BetaResumptionTokenRequiredError]
        # @raise [Anthropic::Models::Beta::BetaResumptionTokenUnusableError]
        # @raise [Anthropic::Models::ThreadAlreadyContinuedError]
        # @raise [Anthropic::Models::ThreadContinueInFlightError]
        # @raise [Anthropic::Models::ThreadFingerprintMismatchError]
        # @raise [Anthropic::Models::ThreadUnsupportedRequestError]
        # @raise [Anthropic::Models::ToolNameConflictError]
        # @raise [Anthropic::Models::ToolReferenceUnresolvedError]
        # @raise [Anthropic::Models::UserProfileRequiredError]
        # @raise [Anthropic::Models::LinkedOrganizationBillingUnavailableError]
        # @raise [Anthropic::Models::LinkedOrganizationSpendLimitReachedError]
        # @raise [Anthropic::Models::LinkedBillingRequiredError]
        # @raise [Anthropic::Models::BetaOrganizationMCPServersDisabledError]
        # @raise [Anthropic::Models::OrganizationMediaURLsDisabledError]
        # @raise [Anthropic::Models::UserProfileBillingNotAuthorizedError]
        # @raise [Anthropic::Models::UserProfileNotBillableError]
        # @raise [Anthropic::Models::ThreadNotFoundError]
        # @raise [Anthropic::Models::SkillReadBlockedUndecryptableError]
        # @raise [Anthropic::Models::RequestBodyTooLargeAfterDecodingError]
        # @raise [Anthropic::Models::ContractSpendLimitReachedError]
        # @raise [Anthropic::Models::EnforcedSpendLimitReachedError]
        # @raise [Anthropic::Models::RampLimitExceededError]
        # @raise [Anthropic::Models::SchemaCompilationRateLimitExceededError]
        # @raise [Anthropic::Models::CMEKKeyUnreachableError]
        # @raise [Anthropic::Models::StorageNotReadyError]
        # @raise [Anthropic::Models::CompactionUnavailableError]
        # @raise [Anthropic::Models::Beta::BetaResumptionTokenCheckUnavailableError]
        #
        # @return [Anthropic::Helpers::Tools::Runner]
        def tool_runner(params)
          params = params.to_h.transform_keys(&:to_sym)
          warn_thinking_enabled(params)
          max_iterations = params.delete(:max_iterations)
          thread = runner_thread(params)
          Anthropic::Helpers::Tools::Runner.new(@client, params:, max_iterations:, thread:)
        end

        private

        # The message thread of a tool runner, `nil` when the runner sends the whole history with
        # every request. Removes `thread` from `params`.
        #
        # @param params [Hash{Symbol=>Object}]
        #
        # @return [Anthropic::Helpers::Threads::BetaMessageThread, nil]
        def runner_thread(params)
          thread = params.delete(:thread)
          unless thread.nil? || thread == false
            raise ArgumentError.new(
              "`thread` on a tool runner can only be `false`, got #{thread.inspect}. " \
              "The runner sets `thread` for each request itself."
            )
          end
          return nil if thread == false || !@client.message_threads?

          Anthropic::Helpers::Threads::BetaMessageThread.new(
            @client,
            params: {},
            unsupported_request_behavior: :continue_unthreaded
          )
        end

        def warn_thinking_enabled(parsed)
          if Anthropic::Resources::Messages::MODELS_TO_WARN_WITH_THINKING_ENABLED.include?(parsed[:model]) &&
             parsed[:thinking] &&
             parsed[:thinking][:type] == "enabled"
            warn(
              "Using Claude with #{parsed[:model]} and 'thinking.type=enabled' is deprecated. " \
              "Use thinking.type=adaptive instead which results in better model performance in " \
              "our testing: https://platform.claude.com/docs/en/build-with-claude/adaptive-thinking"
            )
          end
        end

        def stream_headers(headers = {})
          headers.merge("x-stainless-helper-method" => "stream")
        end

        # @api private
        #
        # @param client [Anthropic::Client]
        def initialize(client:)
          @client = client
          @batches = Anthropic::Resources::Beta::Messages::Batches.new(client: client)
        end
      end
    end
  end
end
