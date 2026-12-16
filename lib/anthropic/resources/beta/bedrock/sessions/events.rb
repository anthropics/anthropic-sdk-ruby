# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Bedrock
        class BedrockSessions
          class BedrockEvents
            # Lists the session's events. The result of a built-in tool call can be a
            # `user.tool_result` event or an `agent.tool_result` event, so handle both.
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Bedrock::Sessions::BedrockEventListParams} for more
            # details.
            #
            # @overload list(session_id, created_at_gt: nil, created_at_gte: nil, created_at_lt: nil, created_at_lte: nil, limit: nil, order: nil, page: nil, types: nil, betas: nil, request_options: {})
            #
            # @param session_id [String] Path param: Session ID to list events for.
            #
            # @param created_at_gt [Time] Query param: Return events created after this time (exclusive).
            #
            # @param created_at_gte [Time] Query param: Return events created at or after this time (inclusive).
            #
            # @param created_at_lt [Time] Query param: Return events created before this time (exclusive).
            #
            # @param created_at_lte [Time] Query param: Return events created at or before this time (inclusive).
            #
            # @param limit [Integer] Query param: Maximum results per page. Default 1000, maximum 1000.
            #
            # @param order [Symbol, Anthropic::Models::Beta::Bedrock::Sessions::BedrockEventListParams::Order] Query param: Sort direction for results, ordered by the event's `processed_at`.
            #
            # @param page [String] Query param: Opaque pagination cursor from a previous response's `next_page`.
            #
            # @param types [Array<Symbol, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType>] Query param: Filter by event type.
            #
            # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
            #
            # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserInterruptEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserDefineOutcomeEvent, Anthropic::Models::Beta::BetaManagedAgentsUserToolResultEvent, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSystemMessageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentCustomToolUseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMessageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThinkingEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMCPToolUseEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentMCPToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolUseEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadMessageReceivedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadMessageSentEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadContextCompactedEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusRescheduledEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusTerminatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadCreatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusTerminatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRescheduledEvent, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionUpdatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionDeletedEvent, Anthropic::Models::Beta::BetaManagedAgentsSessionUsageEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentMCPElicitationEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelRequestStartEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelRequestEndEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationStartEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationEndEvent>]
            #
            # @see Anthropic::Models::Beta::Bedrock::Sessions::BedrockEventListParams
            def list(session_id, params = {})
              query_params =
                [
                  :created_at_gt,
                  :created_at_gte,
                  :created_at_lt,
                  :created_at_lte,
                  :limit,
                  :order,
                  :page,
                  :types
                ]
              parsed, options =
                Anthropic::Beta::Bedrock::Sessions::BedrockEventListParams.dump_request(params, :session_id)
              query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
              @client.request(
                qualifiers: {beta: "true", bedrock: "true"},
                span_name: Anthropic::Internal::Tracing::SpanName::SESSIONS_EVENTS_LIST,
                span_attributes: {"anthropic.session.id" => session_id},
                span_route: "/v1/sessions/{session_id}/events",
                span_query: %w[
                  created_at[gt]
                  created_at[gte]
                  created_at[lt]
                  created_at[lte]
                  limit
                  order
                  page
                  types
                ],
                method: :get,
                path: ["v1/sessions/%1$s/events", session_id],
                query: query.transform_keys(
                  created_at_gt: "created_at[gt]",
                  created_at_gte: "created_at[gte]",
                  created_at_lt: "created_at[lt]",
                  created_at_lte: "created_at[lte]"
                ),
                headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
                page: Anthropic::Internal::PageCursor,
                model: Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEvent,
                options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
              )
            end

            # Sends events to the session. Unless it holds only `user.interrupt` events, the
            # request tries to start the session's sandbox if none is running. In a session
            # that has an `s3_mount` or `s3_object` resource, the request does not wait for
            # the sandbox: if the sandbox does not start, the request still succeeds. In such
            # a session, `session.error` events report a failed mount or copy, or a
            # `working_directory` that cannot be created, and can report other causes.
            # Messages the session accepted are kept if the sandbox does not start, so do not
            # send them again. In a session with no S3 resource and no S3 skills folder, the
            # request can wait for the sandbox and fail if it does not start.
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Bedrock::Sessions::BedrockEventSendParams} for more
            # details.
            #
            # @overload send_(session_id, events:, betas: nil, request_options: {})
            #
            # @param session_id [String] Path param: Session ID to send events to.
            #
            # @param events [Array<Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserInterruptEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSystemMessageEventParams, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEventParams>] Body param: Events to send to the `session`, applied in order.
            #
            # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
            #
            # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsSendBedrockSessionEvents]
            #
            # @see Anthropic::Models::Beta::Bedrock::Sessions::BedrockEventSendParams
            def send_(session_id, params)
              parsed, options =
                Anthropic::Beta::Bedrock::Sessions::BedrockEventSendParams.dump_request(params, :session_id)
              header_params = {betas: "anthropic-beta"}
              @client.request(
                qualifiers: {beta: "true", bedrock: "true"},
                span_name: Anthropic::Internal::Tracing::SpanName::SESSIONS_EVENTS_SEND,
                span_attributes: {"anthropic.session.id" => session_id},
                span_route: "/v1/sessions/{session_id}/events",
                method: :post,
                path: ["v1/sessions/%1$s/events", session_id],
                headers: parsed.slice(*header_params.keys).transform_keys(header_params),
                body: parsed.except(*header_params.keys),
                model: Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsSendBedrockSessionEvents,
                options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
              )
            end

            # Streams the session's events. The result of a built-in tool call can be a
            # `user.tool_result` event or an `agent.tool_result` event, so handle both.
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Bedrock::Sessions::BedrockEventStreamParams} for more
            # details.
            #
            # @overload stream_events(session_id, event_deltas: nil, betas: nil, request_options: {})
            #
            # @param session_id [String] Path param: Session ID to stream events from.
            #
            # @param event_deltas [Array<Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockDeltaType>] Query param: When set, this connection also receives streaming deltas…
            #
            # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
            #
            # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [Anthropic::Internal::Type::BaseStream<Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserInterruptEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserDefineOutcomeEvent, Anthropic::Models::Beta::BetaManagedAgentsUserToolResultEvent, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSystemMessageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentCustomToolUseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMessageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThinkingEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMCPToolUseEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentMCPToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolUseEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadMessageReceivedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadMessageSentEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadContextCompactedEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusRescheduledEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusTerminatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadCreatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusTerminatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRescheduledEvent, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionUpdatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionDeletedEvent, Anthropic::Models::Beta::BetaManagedAgentsSessionUsageEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentMCPElicitationEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelRequestStartEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelRequestEndEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationStartEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationEndEvent, Anthropic::Models::Beta::BetaManagedAgentsStartEvent, Anthropic::Models::Beta::BetaManagedAgentsDeltaEvent>]
            #
            # @see Anthropic::Models::Beta::Bedrock::Sessions::BedrockEventStreamParams
            def stream_events(session_id, params = {})
              query_params = [:event_deltas]
              parsed, options =
                Anthropic::Beta::Bedrock::Sessions::BedrockEventStreamParams.dump_request(params, :session_id)
              query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
              @client.request(
                qualifiers: {beta: "true", bedrock: "true"},
                span_name: Anthropic::Internal::Tracing::SpanName::SESSIONS_EVENTS_STREAM,
                span_attributes: {"anthropic.session.id" => session_id},
                span_route: "/v1/sessions/{session_id}/events/stream",
                span_query: %w[event_deltas],
                method: :get,
                path: ["v1/sessions/%1$s/events/stream", session_id],
                query: query,
                headers: {
                  "accept" => "text/event-stream",
                  "accept-encoding" => "identity",
                  **parsed.except(*query_params)
                }.transform_keys(betas: "anthropic-beta"),
                stream: Anthropic::Internal::Stream,
                model: Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionEvents,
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
