# typed: strong

module Anthropic
  module Resources
    class Beta
      class Bedrock
        class BedrockSessions
          class BedrockEvents
            # Lists the session's events. The result of a built-in tool call can be a
            # `user.tool_result` event or an `agent.tool_result` event, so handle both.
            sig do
              params(
                session_id: String,
                created_at_gt: Time,
                created_at_gte: Time,
                created_at_lt: Time,
                created_at_lte: Time,
                limit: Integer,
                order:
                  Anthropic::Beta::Bedrock::Sessions::BedrockEventListParams::Order::OrSymbol,
                page: String,
                types:
                  T::Array[
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEventType::OrSymbol
                  ],
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(
                Anthropic::Internal::PageCursor[
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionEvent::Variants
                ]
              )
            end
            def list(
              # Path param: Session ID to list events for.
              session_id,
              # Query param: Return events created after this time (exclusive). Compared against
              # the event's `processed_at` value.
              created_at_gt: nil,
              # Query param: Return events created at or after this time (inclusive). Compared
              # against the event's `processed_at` value.
              created_at_gte: nil,
              # Query param: Return events created before this time (exclusive). Compared
              # against the event's `processed_at` value.
              created_at_lt: nil,
              # Query param: Return events created at or before this time (inclusive). Compared
              # against the event's `processed_at` value.
              created_at_lte: nil,
              # Query param: Maximum results per page. Default 1000, maximum 1000.
              limit: nil,
              # Query param: Sort direction for results, ordered by the event's `processed_at`.
              # Defaults to `asc` (chronological).
              order: nil,
              # Query param: Opaque pagination cursor from a previous response's `next_page`.
              page: nil,
              # Query param: Filter by event type. Values match the `type` field on returned
              # events (for example, `user.message` or `agent.tool_use`). Omit to return all
              # event types. If the service does not support MCP elicitation, a request that
              # names `agent.mcp_elicitation` or `user.mcp_elicitation_response` fails with a
              # 400 error. Send the request again without those types.
              types: nil,
              # Header param: This endpoint is in beta: requests must send
              # `managed-agents-2026-04-01` in this header.
              betas: nil,
              request_options: {}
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
            sig do
              params(
                session_id: String,
                events:
                  T::Array[
                    T.any(
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEventParams::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsUserInterruptEventParams::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEventParams::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEventParams::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsSystemMessageEventParams::OrHash,
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEventParams::OrHash
                    )
                  ],
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsSendBedrockSessionEvents
              )
            end
            def send_(
              # Path param: Session ID to send events to.
              session_id,
              # Body param: Events to send to the `session`, applied in order. Maximum 1000
              # events.
              events:,
              # Header param: This endpoint is in beta: requests must send
              # `managed-agents-2026-04-01` in this header.
              betas: nil,
              request_options: {}
            )
            end

            # Streams the session's events. The result of a built-in tool call can be a
            # `user.tool_result` event or an `agent.tool_result` event, so handle both.
            sig do
              params(
                session_id: String,
                event_deltas:
                  T::Array[
                    Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockDeltaType::OrSymbol
                  ],
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(
                Anthropic::Internal::Type::BaseStream[
                  T.noreturn,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionEvents::Variants
                ]
              )
            end
            def stream_events(
              # Path param: Session ID to stream events from.
              session_id,
              # Query param: When set, this connection also receives streaming deltas
              # (`event_start`, `event_delta`) while an event is being produced, before the
              # event itself arrives. Deltas are best-effort; when the final event is produced
              # it carries the complete content. A model request that ends early (an error or
              # interrupt) produces no final event — its terminal `span.model_request_end`
              # closes the preview. Accepts one or more event types to preview and may be
              # repeated: `agent.message` streams `content_delta` fragments; `agent.thinking` is
              # start-only — a signal that the agent has begun extended thinking, concluded by
              # the `agent.thinking` event itself. Only previews of the requested event types
              # are sent.
              event_deltas: nil,
              # Header param: This endpoint is in beta: requests must send
              # `managed-agents-2026-04-01` in this header.
              betas: nil,
              request_options: {}
            )
            end

            # @api private
            sig { params(client: Anthropic::Client).returns(T.attached_class) }
            def self.new(client:)
            end
          end
        end
      end
    end
  end
end
