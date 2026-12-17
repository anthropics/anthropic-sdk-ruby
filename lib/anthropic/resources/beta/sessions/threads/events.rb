# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Sessions
        class Threads
          class Events
            # List Session Thread Events
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Sessions::Threads::EventListParams} for more details.
            #
            # @overload list(thread_id, session_id:, limit: nil, page: nil, betas: nil, workspace_id: nil, request_options: {})
            #
            # @param thread_id [String] Path param
            #
            # @param session_id [String] Path param
            #
            # @param limit [Integer] Query param
            #
            # @param page [String] Query param
            #
            # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
            #
            # @param workspace_id [String] Header param: Optional header to select the Workspace for this request.
            #
            # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserMessageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserInterruptEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentCustomToolUseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMessageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThinkingEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMCPToolUseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMCPToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolUseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadMessageReceivedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadMessageSentEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadContextCompactedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionErrorEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusRescheduledEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusTerminatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadCreatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationStartEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationEndEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelRequestStartEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelRequestEndEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserDefineOutcomeEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionDeletedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusTerminatedEvent, Anthropic::Models::Beta::BetaManagedAgentsUserToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRescheduledEvent, Anthropic::Models::Beta::BetaManagedAgentsSessionUpdatedEvent, Anthropic::Models::Beta::BetaManagedAgentsSystemMessageEvent, Anthropic::Models::Beta::BetaManagedAgentsSessionUsageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserMCPSkillConfirmationEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunCreatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusEndedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunPhaseStartedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunPhaseEndedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunErrorEvent>]
            #
            # @see Anthropic::Models::Beta::Sessions::Threads::EventListParams
            def list(thread_id, params)
              query_params = [:limit, :page]
              parsed, options =
                Anthropic::Beta::Sessions::Threads::EventListParams.dump_request(params, :thread_id)
              session_id =
                parsed.delete(:session_id) do
                  raise ArgumentError.new("missing required path argument #{_1}")
                end
              query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
              @client.request(
                qualifiers: {beta: "true"},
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
                headers: parsed.except(*query_params).transform_keys(
                  betas: "anthropic-beta", workspace_id: "anthropic-workspace-id"
                ),
                page: Anthropic::Internal::PageCursor,
                model: Anthropic::Beta::Sessions::BetaManagedAgentsSessionEvent,
                options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
              )
            end

            # Stream Session Thread Events
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Sessions::Threads::EventStreamParams} for more
            # details.
            #
            # @overload stream_events(thread_id, session_id:, event_deltas: nil, betas: nil, workspace_id: nil, request_options: {})
            #
            # @param thread_id [String] Path param
            #
            # @param session_id [String] Path param
            #
            # @param event_deltas [Array<Symbol, Anthropic::Models::Beta::BetaManagedAgentsDeltaType>] Query param: When set, this connection also receives streaming deltas…
            #
            # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
            #
            # @param workspace_id [String] Header param: Optional header to select the Workspace for this request.
            #
            # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [Anthropic::Internal::Type::BaseStream<Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserMessageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserInterruptEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentCustomToolUseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMessageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThinkingEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMCPToolUseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMCPToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolUseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadMessageReceivedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadMessageSentEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadContextCompactedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionErrorEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusRescheduledEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusTerminatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadCreatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationStartEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationEndEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelRequestStartEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelRequestEndEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserDefineOutcomeEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionDeletedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusTerminatedEvent, Anthropic::Models::Beta::BetaManagedAgentsUserToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRescheduledEvent, Anthropic::Models::Beta::BetaManagedAgentsSessionUpdatedEvent, Anthropic::Models::Beta::BetaManagedAgentsStartEvent, Anthropic::Models::Beta::BetaManagedAgentsDeltaEvent, Anthropic::Models::Beta::BetaManagedAgentsSystemMessageEvent, Anthropic::Models::Beta::BetaManagedAgentsSessionUsageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserMCPSkillConfirmationEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunCreatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusEndedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunPhaseStartedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunPhaseEndedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunErrorEvent>]
            #
            # @see Anthropic::Models::Beta::Sessions::Threads::EventStreamParams
            def stream_events(thread_id, params)
              query_params = [:event_deltas]
              parsed, options =
                Anthropic::Beta::Sessions::Threads::EventStreamParams.dump_request(params, :thread_id)
              session_id =
                parsed.delete(:session_id) do
                  raise ArgumentError.new("missing required path argument #{_1}")
                end
              query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
              @client.request(
                qualifiers: {beta: "true"},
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
                }.transform_keys(betas: "anthropic-beta", workspace_id: "anthropic-workspace-id"),
                stream: Anthropic::Internal::Stream,
                model: Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents,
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
