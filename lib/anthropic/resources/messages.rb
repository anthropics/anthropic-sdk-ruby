# frozen_string_literal: true

module Anthropic
  module Resources
    class Messages
      MODELS_TO_WARN_WITH_THINKING_ENABLED = ["claude-opus-4-6", "claude-mythos-preview"].freeze

      # @return [Anthropic::Resources::Messages::Batches]
      attr_reader :batches

      # See {Anthropic::Resources::Messages#stream} for streaming counterpart.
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
      # {Anthropic::Models::MessageCreateParams} for more details.
      #
      # @overload create(max_tokens:, messages:, model:, cache_control: nil, container: nil, diagnostics: nil, inference_geo: nil, metadata: nil, output_config: nil, service_tier: nil, speed: nil, stop_sequences: nil, system_: nil, thinking: nil, tool_choice: nil, tools: nil, user_profile_id: nil, workspace_id: nil, request_options: {})
      #
      # @param max_tokens [Integer] Body param: The maximum number of tokens to generate before stopping.
      #
      # @param messages [Array<Anthropic::Models::UserMessageParam, Anthropic::Models::AssistantMessageParam, Anthropic::Models::SystemMessageParam>] Body param: Input messages.
      #
      # @param model [Symbol, String, Anthropic::Models::Model] Body param: The model that will complete your prompt.
      #
      # @param cache_control [Anthropic::Models::CacheControlEphemeral, nil] Body param: Top-level cache control automatically applies a cache_control…
      #
      # @param container [Anthropic::Models::ContainerParams, String, nil] Body param: Container identifier for reuse across requests.
      #
      # @param diagnostics [Anthropic::Models::DiagnosticsParam, nil] Body param: Request-level diagnostics.
      #
      # @param inference_geo [String, nil] Body param: Specifies the geographic region for inference processing.
      #
      # @param metadata [Anthropic::Models::Metadata] Body param: An object describing metadata about the request.
      #
      # @param output_config [Anthropic::Models::OutputConfig] Body param: Configuration options for the model's output, such as the output…
      #
      # @param service_tier [Symbol, Anthropic::Models::MessageCreateParams::ServiceTier] Body param: Determines whether to use priority capacity (if available) or…
      #
      # @param speed [Symbol, Anthropic::Models::MessageCreateParams::Speed, nil] Body param: The inference speed mode for this request.
      #
      # @param stop_sequences [Array<String>] Body param: Custom text sequences that will cause the model to stop generating.
      #
      # @param system_ [String, Array<Anthropic::Models::TextBlockParam>] Body param: System prompt.
      #
      # @param thinking [Anthropic::Models::ThinkingConfigEnabled, Anthropic::Models::ThinkingConfigDisabled, Anthropic::Models::ThinkingConfigBetweenTools, Anthropic::Models::ThinkingConfigAdaptive] Body param: Configuration for Claude's thinking.
      #
      # @param tool_choice [Anthropic::Models::ToolChoiceAuto, Anthropic::Models::ToolChoiceAny, Anthropic::Models::ToolChoiceTool, Anthropic::Models::ToolChoiceNone] Body param: How the model should use the provided tools.
      #
      # @param tools [Array<Anthropic::Models::Tool, Anthropic::Models::ToolBash20250124, Anthropic::Models::CodeExecutionTool20250522, Anthropic::Models::CodeExecutionTool20250825, Anthropic::Models::CodeExecutionTool20260120, Anthropic::Models::CodeExecutionTool20260521, Anthropic::Models::BrowserToolset20260801, Anthropic::Models::MemoryTool20250818, Anthropic::Models::ComputerToolset20260801, Anthropic::Models::ToolTextEditor20250124, Anthropic::Models::ToolTextEditor20250429, Anthropic::Models::ToolTextEditor20250728, Anthropic::Models::WebSearchTool20250305, Anthropic::Models::WebFetchTool20250910, Anthropic::Models::WebSearchTool20260209, Anthropic::Models::WebFetchTool20260209, Anthropic::Models::WebFetchTool20260309, Anthropic::Models::WebSearchTool20260318, Anthropic::Models::WebFetchTool20260318, Anthropic::Models::ToolSearchToolBm25_20251119, Anthropic::Models::ToolSearchToolRegex20251119, Anthropic::Models::WaitTool20261101>] Body param: Definitions of tools that the model may use.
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
      # @raise [Anthropic::Models::MediaDownloadFailedError]
      # @raise [Anthropic::Models::MediaProcessingFailedError]
      # @raise [Anthropic::Models::OrganizationOnHoldError]
      # @raise [Anthropic::Models::OrganizationURLFetchDisabledError]
      # @raise [Anthropic::Models::RequestBodyEncodingInvalidError]
      # @raise [Anthropic::Models::RequestBodyEncodingUnsupportedError]
      # @raise [Anthropic::Models::RequestJSONValuesLimitExceededError]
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
      #
      # @return [Anthropic::Models::Message]
      #
      # @see Anthropic::Models::MessageCreateParams
      def create(params)
        parsed, options = Anthropic::MessageCreateParams.dump_request(params)
        if parsed[:stream]
          message = "Please use `#stream` for the streaming use case."
          raise ArgumentError.new(message)
        end

        warn_thinking_enabled(parsed)

        tools, models = Anthropic::Helpers::Messages.distill_input_schema_models!(parsed, strict: nil)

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

        header_params = {user_profile_id: "anthropic-user-profile-id", workspace_id: "anthropic-workspace-id"}
        @client.request(
          span_name: Anthropic::Internal::Tracing::SpanName::MESSAGES_CREATE,
          span_route: "/v1/messages",
          method: :post,
          path: "v1/messages",
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: Anthropic::Message,
          unwrap: unwrap,
          options: options
        )
      end

      alias_method :parse, :create

      # See {Anthropic::Resources::Messages#create} for non-streaming counterpart.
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
      # {Anthropic::Models::MessageCreateParams} for more details.
      #
      # @overload stream_raw(max_tokens:, messages:, model:, cache_control: nil, container: nil, diagnostics: nil, inference_geo: nil, metadata: nil, output_config: nil, service_tier: nil, speed: nil, stop_sequences: nil, system_: nil, thinking: nil, tool_choice: nil, tools: nil, user_profile_id: nil, workspace_id: nil, request_options: {})
      #
      # @param max_tokens [Integer] Body param: The maximum number of tokens to generate before stopping.
      #
      # @param messages [Array<Anthropic::Models::UserMessageParam, Anthropic::Models::AssistantMessageParam, Anthropic::Models::SystemMessageParam>] Body param: Input messages.
      #
      # @param model [Symbol, String, Anthropic::Models::Model] Body param: The model that will complete your prompt.
      #
      # @param cache_control [Anthropic::Models::CacheControlEphemeral, nil] Body param: Top-level cache control automatically applies a cache_control…
      #
      # @param container [Anthropic::Models::ContainerParams, String, nil] Body param: Container identifier for reuse across requests.
      #
      # @param diagnostics [Anthropic::Models::DiagnosticsParam, nil] Body param: Request-level diagnostics.
      #
      # @param inference_geo [String, nil] Body param: Specifies the geographic region for inference processing.
      #
      # @param metadata [Anthropic::Models::Metadata] Body param: An object describing metadata about the request.
      #
      # @param output_config [Anthropic::Models::OutputConfig] Body param: Configuration options for the model's output, such as the output…
      #
      # @param service_tier [Symbol, Anthropic::Models::MessageCreateParams::ServiceTier] Body param: Determines whether to use priority capacity (if available) or…
      #
      # @param speed [Symbol, Anthropic::Models::MessageCreateParams::Speed, nil] Body param: The inference speed mode for this request.
      #
      # @param stop_sequences [Array<String>] Body param: Custom text sequences that will cause the model to stop generating.
      #
      # @param system_ [String, Array<Anthropic::Models::TextBlockParam>] Body param: System prompt.
      #
      # @param thinking [Anthropic::Models::ThinkingConfigEnabled, Anthropic::Models::ThinkingConfigDisabled, Anthropic::Models::ThinkingConfigBetweenTools, Anthropic::Models::ThinkingConfigAdaptive] Body param: Configuration for Claude's thinking.
      #
      # @param tool_choice [Anthropic::Models::ToolChoiceAuto, Anthropic::Models::ToolChoiceAny, Anthropic::Models::ToolChoiceTool, Anthropic::Models::ToolChoiceNone] Body param: How the model should use the provided tools.
      #
      # @param tools [Array<Anthropic::Models::Tool, Anthropic::Models::ToolBash20250124, Anthropic::Models::CodeExecutionTool20250522, Anthropic::Models::CodeExecutionTool20250825, Anthropic::Models::CodeExecutionTool20260120, Anthropic::Models::CodeExecutionTool20260521, Anthropic::Models::BrowserToolset20260801, Anthropic::Models::MemoryTool20250818, Anthropic::Models::ComputerToolset20260801, Anthropic::Models::ToolTextEditor20250124, Anthropic::Models::ToolTextEditor20250429, Anthropic::Models::ToolTextEditor20250728, Anthropic::Models::WebSearchTool20250305, Anthropic::Models::WebFetchTool20250910, Anthropic::Models::WebSearchTool20260209, Anthropic::Models::WebFetchTool20260209, Anthropic::Models::WebFetchTool20260309, Anthropic::Models::WebSearchTool20260318, Anthropic::Models::WebFetchTool20260318, Anthropic::Models::ToolSearchToolBm25_20251119, Anthropic::Models::ToolSearchToolRegex20251119, Anthropic::Models::WaitTool20261101>] Body param: Definitions of tools that the model may use.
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
      # @raise [Anthropic::Models::MediaDownloadFailedError]
      # @raise [Anthropic::Models::MediaProcessingFailedError]
      # @raise [Anthropic::Models::OrganizationOnHoldError]
      # @raise [Anthropic::Models::OrganizationURLFetchDisabledError]
      # @raise [Anthropic::Models::RequestBodyEncodingInvalidError]
      # @raise [Anthropic::Models::RequestBodyEncodingUnsupportedError]
      # @raise [Anthropic::Models::RequestJSONValuesLimitExceededError]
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
      #
      # @return [Anthropic::Internal::Type::BaseStream<Anthropic::Models::RawMessageStartEvent, Anthropic::Models::RawMessageDeltaEvent, Anthropic::Models::RawMessageStopEvent, Anthropic::Models::RawContentBlockStartEvent, Anthropic::Models::RawContentBlockDeltaEvent, Anthropic::Models::RawContentBlockStopEvent>]
      #
      # @see Anthropic::Models::MessageCreateParams
      def stream_raw(params)
        parsed, options = Anthropic::MessageCreateParams.dump_request(params)
        unless parsed.fetch(:stream, true)
          message = "Please use `#create` for the non-streaming use case."
          raise ArgumentError.new(message)
        end
        parsed.store(:stream, true)
        Anthropic::Helpers::Messages.distill_input_schema_models!(parsed, strict: nil)

        header_params = {user_profile_id: "anthropic-user-profile-id", workspace_id: "anthropic-workspace-id"}
        @client.request(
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
          model: Anthropic::RawMessageStreamEvent,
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
      # {Anthropic::Models::MessageCountTokensParams} for more details.
      #
      # @overload count_tokens(messages:, model:, cache_control: nil, output_config: nil, speed: nil, system_: nil, thinking: nil, tool_choice: nil, tools: nil, user_profile_id: nil, workspace_id: nil, request_options: {})
      #
      # @param messages [Array<Anthropic::Models::UserMessageParam, Anthropic::Models::AssistantMessageParam, Anthropic::Models::SystemMessageParam>] Body param: Input messages.
      #
      # @param model [Symbol, String, Anthropic::Models::Model] Body param: The model that will complete your prompt.
      #
      # @param cache_control [Anthropic::Models::CacheControlEphemeral, nil] Body param: Top-level cache control automatically applies a cache_control…
      #
      # @param output_config [Anthropic::Models::OutputConfig] Body param: Configuration options for the model's output, such as the output…
      #
      # @param speed [Symbol, Anthropic::Models::MessageCountTokensParams::Speed, nil] Body param: The inference speed mode for this request.
      #
      # @param system_ [String, Array<Anthropic::Models::TextBlockParam>] Body param: System prompt.
      #
      # @param thinking [Anthropic::Models::ThinkingConfigEnabled, Anthropic::Models::ThinkingConfigDisabled, Anthropic::Models::ThinkingConfigBetweenTools, Anthropic::Models::ThinkingConfigAdaptive] Body param: Configuration for Claude's thinking.
      #
      # @param tool_choice [Anthropic::Models::ToolChoiceAuto, Anthropic::Models::ToolChoiceAny, Anthropic::Models::ToolChoiceTool, Anthropic::Models::ToolChoiceNone] Body param: How the model should use the provided tools.
      #
      # @param tools [Array<Anthropic::Models::Tool, Anthropic::Models::ToolBash20250124, Anthropic::Models::CodeExecutionTool20250522, Anthropic::Models::CodeExecutionTool20250825, Anthropic::Models::CodeExecutionTool20260120, Anthropic::Models::CodeExecutionTool20260521, Anthropic::Models::BrowserToolset20260801, Anthropic::Models::MemoryTool20250818, Anthropic::Models::ComputerToolset20260801, Anthropic::Models::ToolTextEditor20250124, Anthropic::Models::ToolTextEditor20250429, Anthropic::Models::ToolTextEditor20250728, Anthropic::Models::WebSearchTool20250305, Anthropic::Models::WebFetchTool20250910, Anthropic::Models::WebSearchTool20260209, Anthropic::Models::WebFetchTool20260209, Anthropic::Models::WebFetchTool20260309, Anthropic::Models::WebSearchTool20260318, Anthropic::Models::WebFetchTool20260318, Anthropic::Models::ToolSearchToolBm25_20251119, Anthropic::Models::ToolSearchToolRegex20251119, Anthropic::Models::WaitTool20261101>] Body param: Definitions of tools that the model may use.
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
      # @raise [Anthropic::Models::MediaProcessingFailedError]
      # @raise [Anthropic::Models::OrganizationOnHoldError]
      # @raise [Anthropic::Models::OrganizationURLFetchDisabledError]
      # @raise [Anthropic::Models::RequestBodyEncodingInvalidError]
      # @raise [Anthropic::Models::RequestBodyEncodingUnsupportedError]
      # @raise [Anthropic::Models::RequestJSONValuesLimitExceededError]
      # @raise [Anthropic::Models::ToolNameConflictError]
      # @raise [Anthropic::Models::ToolReferenceUnresolvedError]
      # @raise [Anthropic::Models::OrganizationMediaURLsDisabledError]
      # @raise [Anthropic::Models::RequestBodyTooLargeAfterDecodingError]
      # @raise [Anthropic::Models::EnforcedSpendLimitReachedError]
      # @raise [Anthropic::Models::CompactionUnavailableError]
      #
      # @return [Anthropic::Models::MessageTokensCount]
      #
      # @see Anthropic::Models::MessageCountTokensParams
      def count_tokens(params)
        parsed, options = Anthropic::MessageCountTokensParams.dump_request(params)
        Anthropic::Helpers::Messages.distill_input_schema_models!(parsed, strict: nil)
        header_params = {user_profile_id: "anthropic-user-profile-id", workspace_id: "anthropic-workspace-id"}
        @client.request(
          span_name: Anthropic::Internal::Tracing::SpanName::MESSAGES_COUNT_TOKENS,
          span_route: "/v1/messages/count_tokens",
          method: :post,
          path: "v1/messages/count_tokens",
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: Anthropic::MessageTokensCount,
          options: options
        )
      end

      # Streams a message through a MessageStream, which accumulates the streamed events
      # and parses tool inputs and structured output.
      #
      # Some parameter documentations has been truncated, see
      # {Anthropic::Models::MessageCreateParams} for more details.
      #
      # @overload stream(max_tokens:, messages:, model:, cache_control: nil, container: nil, diagnostics: nil, inference_geo: nil, metadata: nil, output_config: nil, service_tier: nil, speed: nil, stop_sequences: nil, system_: nil, thinking: nil, tool_choice: nil, tools: nil, user_profile_id: nil, workspace_id: nil, request_options: {})
      #
      # @param max_tokens [Integer] Body param: The maximum number of tokens to generate before stopping.
      #
      # @param messages [Array<Anthropic::Models::UserMessageParam, Anthropic::Models::AssistantMessageParam, Anthropic::Models::SystemMessageParam>] Body param: Input messages.
      #
      # @param model [Symbol, String, Anthropic::Models::Model] Body param: The model that will complete your prompt.
      #
      # @param cache_control [Anthropic::Models::CacheControlEphemeral, nil] Body param: Top-level cache control automatically applies a cache_control…
      #
      # @param container [Anthropic::Models::ContainerParams, String, nil] Body param: Container identifier for reuse across requests.
      #
      # @param diagnostics [Anthropic::Models::DiagnosticsParam, nil] Body param: Request-level diagnostics.
      #
      # @param inference_geo [String, nil] Body param: Specifies the geographic region for inference processing.
      #
      # @param metadata [Anthropic::Models::Metadata] Body param: An object describing metadata about the request.
      #
      # @param output_config [Anthropic::Models::OutputConfig] Body param: Configuration options for the model's output, such as the output…
      #
      # @param service_tier [Symbol, Anthropic::Models::MessageCreateParams::ServiceTier] Body param: Determines whether to use priority capacity (if available) or…
      #
      # @param speed [Symbol, Anthropic::Models::MessageCreateParams::Speed, nil] Body param: The inference speed mode for this request.
      #
      # @param stop_sequences [Array<String>] Body param: Custom text sequences that will cause the model to stop generating.
      #
      # @param system_ [String, Array<Anthropic::Models::TextBlockParam>] Body param: System prompt.
      #
      # @param thinking [Anthropic::Models::ThinkingConfigEnabled, Anthropic::Models::ThinkingConfigDisabled, Anthropic::Models::ThinkingConfigBetweenTools, Anthropic::Models::ThinkingConfigAdaptive] Body param: Configuration for Claude's thinking.
      #
      # @param tool_choice [Anthropic::Models::ToolChoiceAuto, Anthropic::Models::ToolChoiceAny, Anthropic::Models::ToolChoiceTool, Anthropic::Models::ToolChoiceNone] Body param: How the model should use the provided tools.
      #
      # @param tools [Array<Anthropic::Models::Tool, Anthropic::Models::ToolBash20250124, Anthropic::Models::CodeExecutionTool20250522, Anthropic::Models::CodeExecutionTool20250825, Anthropic::Models::CodeExecutionTool20260120, Anthropic::Models::CodeExecutionTool20260521, Anthropic::Models::BrowserToolset20260801, Anthropic::Models::MemoryTool20250818, Anthropic::Models::ComputerToolset20260801, Anthropic::Models::ToolTextEditor20250124, Anthropic::Models::ToolTextEditor20250429, Anthropic::Models::ToolTextEditor20250728, Anthropic::Models::WebSearchTool20250305, Anthropic::Models::WebFetchTool20250910, Anthropic::Models::WebSearchTool20260209, Anthropic::Models::WebFetchTool20260209, Anthropic::Models::WebFetchTool20260309, Anthropic::Models::WebSearchTool20260318, Anthropic::Models::WebFetchTool20260318, Anthropic::Models::ToolSearchToolBm25_20251119, Anthropic::Models::ToolSearchToolRegex20251119, Anthropic::Models::WaitTool20261101>] Body param: Definitions of tools that the model may use.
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
      # @raise [Anthropic::Models::MediaDownloadFailedError]
      # @raise [Anthropic::Models::MediaProcessingFailedError]
      # @raise [Anthropic::Models::OrganizationOnHoldError]
      # @raise [Anthropic::Models::OrganizationURLFetchDisabledError]
      # @raise [Anthropic::Models::RequestBodyEncodingInvalidError]
      # @raise [Anthropic::Models::RequestBodyEncodingUnsupportedError]
      # @raise [Anthropic::Models::RequestJSONValuesLimitExceededError]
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
      #
      # @return [Anthropic::Helpers::Streaming::MessageStream]
      def stream(params)
        parsed = Anthropic::Models::MessageCreateParams.dump_request(params).first
        warn_thinking_enabled(parsed)
        tools, models = Anthropic::Helpers::Messages.distill_input_schema_models!(parsed, strict: nil)
        Anthropic::Streaming::MessageStream.new(raw_stream: stream_raw(params), tools:, models:)
      end

      private

      def warn_thinking_enabled(parsed)
        if MODELS_TO_WARN_WITH_THINKING_ENABLED.include?(parsed[:model]) &&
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
        @batches = Anthropic::Resources::Messages::Batches.new(client: client)
      end
    end
  end
end
