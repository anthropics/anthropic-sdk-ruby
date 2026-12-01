# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          # The `type` of a session event on Amazon Bedrock.
          module BetaManagedAgentsBedrockSessionEventType
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            USER_MESSAGE =
              T.let(
                :"user.message",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            USER_INTERRUPT =
              T.let(
                :"user.interrupt",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            USER_TOOL_CONFIRMATION =
              T.let(
                :"user.tool_confirmation",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            USER_CUSTOM_TOOL_RESULT =
              T.let(
                :"user.custom_tool_result",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            USER_DEFINE_OUTCOME =
              T.let(
                :"user.define_outcome",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            USER_TOOL_RESULT =
              T.let(
                :"user.tool_result",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            SYSTEM_MESSAGE =
              T.let(
                :"system.message",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            AGENT_CUSTOM_TOOL_USE =
              T.let(
                :"agent.custom_tool_use",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            AGENT_MESSAGE =
              T.let(
                :"agent.message",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            AGENT_THINKING =
              T.let(
                :"agent.thinking",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            AGENT_MCP_TOOL_USE =
              T.let(
                :"agent.mcp_tool_use",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            AGENT_MCP_TOOL_RESULT =
              T.let(
                :"agent.mcp_tool_result",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            AGENT_TOOL_USE =
              T.let(
                :"agent.tool_use",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            AGENT_TOOL_RESULT =
              T.let(
                :"agent.tool_result",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            AGENT_THREAD_MESSAGE_RECEIVED =
              T.let(
                :"agent.thread_message_received",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            AGENT_THREAD_MESSAGE_SENT =
              T.let(
                :"agent.thread_message_sent",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            AGENT_THREAD_CONTEXT_COMPACTED =
              T.let(
                :"agent.thread_context_compacted",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            SESSION_ERROR =
              T.let(
                :"session.error",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            SESSION_STATUS_RESCHEDULED =
              T.let(
                :"session.status_rescheduled",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            SESSION_STATUS_RUNNING =
              T.let(
                :"session.status_running",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            SESSION_STATUS_IDLE =
              T.let(
                :"session.status_idle",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            SESSION_STATUS_TERMINATED =
              T.let(
                :"session.status_terminated",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            SESSION_THREAD_CREATED =
              T.let(
                :"session.thread_created",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            SESSION_THREAD_STATUS_RUNNING =
              T.let(
                :"session.thread_status_running",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            SESSION_THREAD_STATUS_IDLE =
              T.let(
                :"session.thread_status_idle",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            SESSION_THREAD_STATUS_TERMINATED =
              T.let(
                :"session.thread_status_terminated",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            SESSION_THREAD_STATUS_RESCHEDULED =
              T.let(
                :"session.thread_status_rescheduled",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            SESSION_UPDATED =
              T.let(
                :"session.updated",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            SESSION_USAGE =
              T.let(
                :"session.usage",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            AGENT_MCP_ELICITATION =
              T.let(
                :"agent.mcp_elicitation",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            USER_MCP_ELICITATION_RESPONSE =
              T.let(
                :"user.mcp_elicitation_response",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            SPAN_MODEL_REQUEST_START =
              T.let(
                :"span.model_request_start",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            SPAN_MODEL_REQUEST_END =
              T.let(
                :"span.model_request_end",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            SPAN_OUTCOME_EVALUATION_START =
              T.let(
                :"span.outcome_evaluation_start",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            SPAN_OUTCOME_EVALUATION_ONGOING =
              T.let(
                :"span.outcome_evaluation_ongoing",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )
            SPAN_OUTCOME_EVALUATION_END =
              T.let(
                :"span.outcome_evaluation_end",
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::TaggedSymbol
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
end
