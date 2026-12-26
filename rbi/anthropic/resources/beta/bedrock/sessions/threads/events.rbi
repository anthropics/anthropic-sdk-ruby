# typed: strong

module Anthropic
  module Resources
    class Beta
      class Bedrock
        class BedrockSessions
          class BedrockThreads
            class BedrockEvents
              # Lists the thread's events. The result of a built-in tool call can be a
              # `user.tool_result` event or an `agent.tool_result` event, so handle both.
              sig do
                params(
                  thread_id: String,
                  session_id: String,
                  limit: Integer,
                  page: String,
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
                # Path param: Thread ID to list events for.
                thread_id,
                # Path param: Unique identifier of the session the thread belongs to.
                session_id:,
                # Query param: Maximum results per page. Default 1000, maximum 1000.
                limit: nil,
                # Query param: Opaque pagination cursor from a previous response's `next_page`.
                # Forward-only.
                page: nil,
                # Header param: This endpoint is in beta: requests must send
                # `managed-agents-2026-04-01` in this header.
                betas: nil,
                request_options: {}
              )
              end

              # Streams the thread's events. The result of a built-in tool call can be a
              # `user.tool_result` event or an `agent.tool_result` event, so handle both.
              sig do
                params(
                  thread_id: String,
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
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Variants
                  ]
                )
              end
              def stream_events(
                # Path param: Thread ID to stream events from.
                thread_id,
                # Path param: Unique identifier of the session the thread belongs to.
                session_id:,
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
              sig do
                params(client: Anthropic::Client).returns(T.attached_class)
              end
              def self.new(client:)
              end
            end
          end
        end
      end
    end
  end
end
