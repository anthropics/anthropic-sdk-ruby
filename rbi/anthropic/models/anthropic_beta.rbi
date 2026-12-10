# typed: strong

module Anthropic
  module Models
    # Beta names you can send in the `anthropic-beta` header.
    #
    # See [Beta headers](https://platform.claude.com/docs/en/api/beta-headers) for how
    # to send them and where to find the name a feature needs.
    module AnthropicBeta
      extend Anthropic::Internal::Type::Union

      Variants =
        T.type_alias { T.any(Anthropic::AnthropicBeta::TaggedSymbol, String) }

      sig { override.returns(T::Array[Anthropic::AnthropicBeta::Variants]) }
      def self.variants
      end

      TaggedSymbol = T.type_alias { T.all(Symbol, Anthropic::AnthropicBeta) }
      OrSymbol = T.type_alias { T.any(Symbol, String) }

      COMPUTER_USE_2024_10_22 =
        T.let(
          :"computer-use-2024-10-22",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      COMPUTER_USE_2025_01_24 =
        T.let(
          :"computer-use-2025-01-24",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      OUTPUT_128K_2025_02_19 =
        T.let(:"output-128k-2025-02-19", Anthropic::AnthropicBeta::TaggedSymbol)
      MCP_CLIENT_2025_04_04 =
        T.let(:"mcp-client-2025-04-04", Anthropic::AnthropicBeta::TaggedSymbol)
      MCP_CLIENT_2025_11_20 =
        T.let(:"mcp-client-2025-11-20", Anthropic::AnthropicBeta::TaggedSymbol)
      DEV_FULL_THINKING_2025_05_14 =
        T.let(
          :"dev-full-thinking-2025-05-14",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      INTERLEAVED_THINKING_2025_05_14 =
        T.let(
          :"interleaved-thinking-2025-05-14",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      CODE_EXECUTION_2025_05_22 =
        T.let(
          :"code-execution-2025-05-22",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      CONTEXT_1M_2025_08_07 =
        T.let(:"context-1m-2025-08-07", Anthropic::AnthropicBeta::TaggedSymbol)
      CONTEXT_MANAGEMENT_2025_06_27 =
        T.let(
          :"context-management-2025-06-27",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      MODEL_CONTEXT_WINDOW_EXCEEDED_2025_08_26 =
        T.let(
          :"model-context-window-exceeded-2025-08-26",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      FAST_MODE_2026_02_01 =
        T.let(:"fast-mode-2026-02-01", Anthropic::AnthropicBeta::TaggedSymbol)
      OUTPUT_300K_2026_03_24 =
        T.let(:"output-300k-2026-03-24", Anthropic::AnthropicBeta::TaggedSymbol)
      USER_PROFILES_2026_03_24 =
        T.let(
          :"user-profiles-2026-03-24",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      USER_PROFILES_2026_08_18 =
        T.let(
          :"user-profiles-2026-08-18",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      USER_PROFILES_2026_09_04 =
        T.let(
          :"user-profiles-2026-09-04",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      ADVISOR_TOOL_2026_03_01 =
        T.let(
          :"advisor-tool-2026-03-01",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      MANAGED_AGENTS_2026_04_01 =
        T.let(
          :"managed-agents-2026-04-01",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      DREAMING_2026_04_21 =
        T.let(:"dreaming-2026-04-21", Anthropic::AnthropicBeta::TaggedSymbol)
      THINKING_TOKEN_COUNT_2026_05_13 =
        T.let(
          :"thinking-token-count-2026-05-13",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      SERVER_SIDE_FALLBACK_2026_06_01 =
        T.let(
          :"server-side-fallback-2026-06-01",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      SERVER_SIDE_FALLBACK_2026_07_01 =
        T.let(
          :"server-side-fallback-2026-07-01",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      FALLBACK_CREDIT_2026_06_01 =
        T.let(
          :"fallback-credit-2026-06-01",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      FALLBACK_CREDIT_2026_07_01 =
        T.let(
          :"fallback-credit-2026-07-01",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      AGENT_MEMORY_2026_07_22 =
        T.let(
          :"agent-memory-2026-07-22",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      MID_CONVERSATION_TOOL_CHANGES_2026_07_01 =
        T.let(
          :"mid-conversation-tool-changes-2026-07-01",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      COMPACT_2026_01_12 =
        T.let(:"compact-2026-01-12", Anthropic::AnthropicBeta::TaggedSymbol)
      COMPUTER_USE_2025_11_24 =
        T.let(
          :"computer-use-2025-11-24",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      MCP_TUNNELS_2026_06_22 =
        T.let(:"mcp-tunnels-2026-06-22", Anthropic::AnthropicBeta::TaggedSymbol)
      STRUCTURED_OUTPUTS_2025_11_13 =
        T.let(
          :"structured-outputs-2025-11-13",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      TASK_BUDGETS_2026_03_13 =
        T.let(
          :"task-budgets-2026-03-13",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      THINKING_DISPLAY_UPDATES_2026_08_18 =
        T.let(
          :"thinking-display-updates-2026-08-18",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      MID_CONVERSATION_OUTPUT_CONFIG_2026_07_01 =
        T.let(
          :"mid-conversation-output-config-2026-07-01",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      THINKING_BINDING_CONTROLS_2026_08_01 =
        T.let(
          :"thinking-binding-controls-2026-08-01",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      MID_CONVERSATION_SYSTEM_CLEAR_AT_2026_08_21 =
        T.let(
          :"mid-conversation-system-clear-at-2026-08-21",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      COMPACT_2026_09_04 =
        T.let(:"compact-2026-09-04", Anthropic::AnthropicBeta::TaggedSymbol)
      INLINE_TOOLS_2026_09_15 =
        T.let(
          :"inline-tools-2026-09-15",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      MCP_CLIENT_2026_09_15 =
        T.let(:"mcp-client-2026-09-15", Anthropic::AnthropicBeta::TaggedSymbol)
      CE_PLUGINS_2026_09_01 =
        T.let(:"ce-plugins-2026-09-01", Anthropic::AnthropicBeta::TaggedSymbol)
      SPEND_LIMIT_READS_2026_09_26 =
        T.let(
          :"spend-limit-reads-2026-09-26",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      TELEMETRY_DESTINATIONS_2026_08_11 =
        T.let(
          :"telemetry-destinations-2026-08-11",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      WEBHOOKS_2026_10_07 =
        T.let(:"webhooks-2026-10-07", Anthropic::AnthropicBeta::TaggedSymbol)
      ADMIN_USER_SIGN_OUT_2026_10_08 =
        T.let(
          :"admin-user-sign-out-2026-10-08",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      MESSAGE_THREADS_2026_08_12 =
        T.let(
          :"message-threads-2026-08-12",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      ANALYTICS_USAGE_COST_2026_08_24 =
        T.let(
          :"analytics-usage-cost-2026-08-24",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      EXPERIMENTAL_CLAUDE_TAG_2026_10_21 =
        T.let(
          :"experimental-claude-tag-2026-10-21",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      # @deprecated This value is no longer needed. Remove it from your requests.
      MESSAGE_BATCHES_2024_09_24 =
        T.let(
          :"message-batches-2024-09-24",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      # @deprecated This value is no longer needed. Remove it from your requests.
      PROMPT_CACHING_2024_07_31 =
        T.let(
          :"prompt-caching-2024-07-31",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      # @deprecated This value is no longer needed. Remove it from your requests.
      PDFS_2024_09_25 =
        T.let(:"pdfs-2024-09-25", Anthropic::AnthropicBeta::TaggedSymbol)
      # @deprecated This value is no longer needed. Remove it from your requests.
      TOKEN_COUNTING_2024_11_01 =
        T.let(
          :"token-counting-2024-11-01",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      # @deprecated This value is no longer needed. Remove it from your requests.
      TOKEN_EFFICIENT_TOOLS_2025_02_19 =
        T.let(
          :"token-efficient-tools-2025-02-19",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      # @deprecated Sending this value selects the beta response shapes. Removing it moves you to
      # the current shapes, so follow the migration steps:
      # https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14
      FILES_API_2025_04_14 =
        T.let(:"files-api-2025-04-14", Anthropic::AnthropicBeta::TaggedSymbol)
      # @deprecated This value is no longer needed. Remove it from your requests.
      EXTENDED_CACHE_TTL_2025_04_11 =
        T.let(
          :"extended-cache-ttl-2025-04-11",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      # @deprecated Sending this value selects the beta response shapes. Removing it moves you to
      # the current shapes, so follow the migration steps:
      # https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02
      SKILLS_2025_10_02 =
        T.let(:"skills-2025-10-02", Anthropic::AnthropicBeta::TaggedSymbol)
      # @deprecated This value is no longer needed. Remove it from your requests.
      CACHE_DIAGNOSIS_2026_04_07 =
        T.let(
          :"cache-diagnosis-2026-04-07",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      # @deprecated This value is no longer needed. Remove it from your requests.
      CE_USER_MANAGEMENT_2026_07_13 =
        T.let(
          :"ce-user-management-2026-07-13",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      ADMIN_IP_ALLOWLIST_2026_10_22 =
        T.let(
          :"admin-ip-allowlist-2026-10-22",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      CE_CLAUDE_CODE_MANAGED_SETTINGS_2026_10_06 =
        T.let(
          :"ce-claude-code-managed-settings-2026-10-06",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      CE_CONNECTORS_2026_09_16 =
        T.let(
          :"ce-connectors-2026-09-16",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      CE_PROJECT_TAGS_2026_10_09 =
        T.let(
          :"ce-project-tags-2026-10-09",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      EFS_2026_10_01 =
        T.let(:"efs-2026-10-01", Anthropic::AnthropicBeta::TaggedSymbol)
      GOOGLE_MANAGED_DATA_CONTROLS_2026_09_01 =
        T.let(
          :"google-managed-data-controls-2026-09-01",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      PLATFORM_EFS_ATTESTATION_2026_11_05 =
        T.let(
          :"platform-efs-attestation-2026-11-05",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
      USER_PROFILES_BILLING_2026_10_01 =
        T.let(
          :"user-profiles-billing-2026-10-01",
          Anthropic::AnthropicBeta::TaggedSymbol
        )
    end
  end
end
