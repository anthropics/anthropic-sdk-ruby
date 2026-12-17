# typed: strong

module Anthropic
  module Resources
    class Beta
      class Sessions
        class Events
          # List Events
          sig do
            params(
              session_id: String,
              created_at_gt: Time,
              created_at_gte: Time,
              created_at_lt: Time,
              created_at_lte: Time,
              limit: Integer,
              order:
                Anthropic::Beta::Sessions::EventListParams::Order::OrSymbol,
              page: String,
              types:
                T::Array[
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionEventType::OrSymbol
                ],
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              workspace_id: String,
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(
              Anthropic::Internal::PageCursor[
                Anthropic::Beta::Sessions::BetaManagedAgentsSessionEvent::Variants
              ]
            )
          end
          def list(
            # Path param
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
            # Query param
            limit: nil,
            # Query param: Sort direction for results, ordered by the event's `processed_at`.
            # Defaults to `asc` (chronological).
            order: nil,
            # Query param: Opaque pagination cursor from a previous response's `next_page`.
            page: nil,
            # Query param: Filter by event type. Values match the `type` field on returned
            # events (for example, `user.message` or `agent.tool_use`). Omit to return all
            # event types.
            types: nil,
            # Header param: This endpoint is in beta: requests must send
            # `managed-agents-2026-04-01` in this header.
            betas: nil,
            # Header param: Optional header to select the Workspace for this request. The
            # value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
            #
            # Only needed for credentials that can act on more than one Workspace. A
            # credential that belongs to a specific Workspace may omit it; if sent, it must
            # match that Workspace.
            workspace_id: nil,
            request_options: {}
          )
          end

          # Send Events
          sig do
            params(
              session_id: String,
              events:
                T::Array[
                  T.any(
                    Anthropic::Beta::Sessions::BetaManagedAgentsUserMessageEventParams::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsUserInterruptEventParams::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEventParams::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEventParams::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsUserDefineOutcomeEventParams::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsUserToolResultEventParams::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsSystemMessageEventParams::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsUserMCPSkillConfirmationEventParams::OrHash
                  )
                ],
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              workspace_id: String,
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(
              Anthropic::Beta::Sessions::BetaManagedAgentsSendSessionEvents
            )
          end
          def send_(
            # Path param
            session_id,
            # Body param: Events to send to the `session`.
            events:,
            # Header param: This endpoint is in beta: requests must send
            # `managed-agents-2026-04-01` in this header.
            betas: nil,
            # Header param: Optional header to select the Workspace for this request. The
            # value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
            #
            # Only needed for credentials that can act on more than one Workspace. A
            # credential that belongs to a specific Workspace may omit it; if sent, it must
            # match that Workspace.
            workspace_id: nil,
            request_options: {}
          )
          end

          # Stream Events
          sig do
            params(
              session_id: String,
              event_deltas:
                T::Array[Anthropic::Beta::BetaManagedAgentsDeltaType::OrSymbol],
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              workspace_id: String,
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(
              Anthropic::Internal::Type::BaseStream[
                T.noreturn,
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionEvents::Variants
              ]
            )
          end
          def stream_events(
            # Path param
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
            # Header param: Optional header to select the Workspace for this request. The
            # value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
            #
            # Only needed for credentials that can act on more than one Workspace. A
            # credential that belongs to a specific Workspace may omit it; if sent, it must
            # match that Workspace.
            workspace_id: nil,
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
