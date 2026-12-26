# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Bedrock
        class BedrockSessions
          class BedrockThreads
            class BedrockEvents
              # Lists the thread's events. The result of a built-in tool call can be a
              # `user.tool_result` event or an `agent.tool_result` event, so handle both.
              #
              # Some parameter documentations has been truncated, see
              # {Anthropic::Models::Beta::Bedrock::Sessions::Threads::BedrockEventListParams}
              # for more details.
              #
              # @overload list(thread_id, session_id:, limit: nil, page: nil, betas: nil, request_options: {})
              #
              # @param thread_id [String] Path param: Thread ID to list events for.
              #
              # @param session_id [String] Path param: Unique identifier of the session the thread belongs to.
              #
              # @param limit [Integer] Query param: Maximum results per page. Default 1000, maximum 1000.
              #
              # @param page [String] Query param: Opaque pagination cursor from a previous response's `next_page`.
              #
              # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
              #
              # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserInterruptEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserDefineOutcomeEvent, Anthropic::Models::Beta::BetaManagedAgentsUserToolResultEvent, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSystemMessageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentCustomToolUseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMessageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThinkingEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMCPToolUseEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentMCPToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolUseEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadMessageReceivedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadMessageSentEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadContextCompactedEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusRescheduledEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusTerminatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadCreatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusTerminatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRescheduledEvent, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionUpdatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionDeletedEvent, Anthropic::Models::Beta::BetaManagedAgentsSessionUsageEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentMCPElicitationEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelRequestStartEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelRequestEndEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationStartEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationEndEvent>]
              #
              # @see Anthropic::Models::Beta::Bedrock::Sessions::Threads::BedrockEventListParams
              def list(thread_id, params)
                query_params = [:limit, :page]
                parsed, options =
                  Anthropic::Beta::Bedrock::Sessions::Threads::BedrockEventListParams.dump_request(
                    params,
                    :thread_id
                  )
                session_id =
                  parsed.delete(:session_id) do
                    raise ArgumentError.new("missing required path argument #{_1}")
                  end
                query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
                @client.request(
                  qualifiers: {beta: "true", bedrock: "true"},
                  span_name: Anthropic::Internal::Tracing::SpanName::SESSIONS_THREADS_EVENTS_LIST,
                  span_attributes: {
                    "anthropic.session.id" => session_id,
                    "anthropic.session.thread.id" => thread_id
                  },
                  span_route: "/v1/sessions/{session_id}/threads/{thread_id}/events",
                  span_query: %w[limit page],
                  method: :get,
                  path: ["v1/sessions/%1$s/threads/%2$s/events", session_id, thread_id],
                  query: query,
                  headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
                  page: Anthropic::Internal::PageCursor,
                  model: Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEvent,
                  options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
                )
              end

              # Streams the thread's events. The result of a built-in tool call can be a
              # `user.tool_result` event or an `agent.tool_result` event, so handle both.
              #
              # Some parameter documentations has been truncated, see
              # {Anthropic::Models::Beta::Bedrock::Sessions::Threads::BedrockEventStreamParams}
              # for more details.
              #
              # @overload stream_events(thread_id, session_id:, event_deltas: nil, betas: nil, request_options: {})
              #
              # @param thread_id [String] Path param: Thread ID to stream events from.
              #
              # @param session_id [String] Path param: Unique identifier of the session the thread belongs to.
              #
              # @param event_deltas [Array<Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockDeltaType>] Query param: When set, this connection also receives streaming deltas…
              #
              # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
              #
              # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @return [Anthropic::Internal::Type::BaseStream<Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserInterruptEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserDefineOutcomeEvent, Anthropic::Models::Beta::BetaManagedAgentsUserToolResultEvent, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSystemMessageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentCustomToolUseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMessageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThinkingEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMCPToolUseEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentMCPToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolUseEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadMessageReceivedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadMessageSentEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadContextCompactedEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusRescheduledEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusTerminatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadCreatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusTerminatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRescheduledEvent, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionUpdatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionDeletedEvent, Anthropic::Models::Beta::BetaManagedAgentsSessionUsageEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentMCPElicitationEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelRequestStartEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelRequestEndEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationStartEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationEndEvent, Anthropic::Models::Beta::BetaManagedAgentsStartEvent, Anthropic::Models::Beta::BetaManagedAgentsDeltaEvent>]
              #
              # @see Anthropic::Models::Beta::Bedrock::Sessions::Threads::BedrockEventStreamParams
              def stream_events(thread_id, params)
                query_params = [:event_deltas]
                parsed, options =
                  Anthropic::Beta::Bedrock::Sessions::Threads::BedrockEventStreamParams.dump_request(
                    params,
                    :thread_id
                  )
                session_id =
                  parsed.delete(:session_id) do
                    raise ArgumentError.new("missing required path argument #{_1}")
                  end
                query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
                @client.request(
                  qualifiers: {beta: "true", bedrock: "true"},
                  span_name: Anthropic::Internal::Tracing::SpanName::SESSIONS_THREADS_EVENTS_STREAM,
                  span_attributes: {
                    "anthropic.session.id" => session_id,
                    "anthropic.session.thread.id" => thread_id
                  },
                  span_route: "/v1/sessions/{session_id}/threads/{thread_id}/stream",
                  span_query: %w[event_deltas],
                  method: :get,
                  path: ["v1/sessions/%1$s/threads/%2$s/stream", session_id, thread_id],
                  query: query,
                  headers: {
                    "accept" => "text/event-stream",
                    "accept-encoding" => "identity",
                    **parsed.except(*query_params)
                  }.transform_keys(betas: "anthropic-beta"),
                  stream: Anthropic::Internal::Stream,
                  model: Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents,
                  options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
                )
              end

              # @api private
              #
              # @param client [Anthropic::Client]
              def initialize(client:)
                @client = client
              end
            end
          end
        end
      end
    end
  end
end
