# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsAgentCustomToolUseEvent < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   Unique identifier for this event.
          #
          #   @return [String]
          required :id, String

          # @!attribute input
          #   Input parameters for the tool call.
          #
          #   @return [Hash{Symbol=>Object}]
          required :input, Anthropic::Internal::Type::HashOf[Anthropic::Internal::Type::Unknown]

          # @!attribute name
          #   Name of the custom tool being called.
          #
          #   @return [String]
          required :name, String

          # @!attribute processed_at
          #   Timestamp when this tool use was processed.
          #
          #   @return [Time]
          required :processed_at, Time

          # @!attribute type
          #
          #   @return [Symbol, :"agent.custom_tool_use"]
          required :type, const: :"agent.custom_tool_use"

          # @!attribute evaluated_permission
          #   The server's permission decision for this call. allow: the call waits for the
          #   client to run the tool and send `user.custom_tool_result`. ask: the call waits
          #   for a `user.tool_confirmation` naming this event's id; if the client allows the
          #   call, it then runs the tool and sends `user.custom_tool_result` for the same id,
          #   and no new `agent.custom_tool_use` event comes for it. deny: the call is not for
          #   the client to run; the server closes it with an error result itself, and any
          #   result the client sends for this id has no effect. Can be absent, for example on
          #   events recorded before custom tools carried a permission policy. An absent value
          #   is not a decision, and the server may have refused the call: run such a call
          #   only once a `session.status_idle` lists its id in `stop_reason.event_ids`. If
          #   `evaluated_permission` is present, do not wait for an idle event.
          #
          #   @return [Symbol, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentEvaluatedPermission, nil]
          optional :evaluated_permission,
                   enum: -> { Anthropic::Beta::Sessions::BetaManagedAgentsAgentEvaluatedPermission }

          # @!attribute evaluation
          #   Which resolved permission_policy produced evaluated_permission: always_allow,
          #   always_ask, or auto (with the server's per-invocation judgement). Absent when
          #   evaluated_permission is absent, and when the server refused the call before any
          #   policy applied (for example, the tool was removed from the session); such a
          #   refusal has evaluated_permission deny.
          #
          #   @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAllow, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAsk, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAuto, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationPreviouslyConfirmed, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAskOnce, nil]
          optional :evaluation, union: -> { Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluation }

          # @!attribute session_thread_id
          #   When set, this event was cross-posted from a subagent's thread to surface its
          #   custom tool use on the primary thread's stream. Empty on the thread's own
          #   events. Informational only: the server routes the matching
          #   `user.custom_tool_result` by `custom_tool_use_id`, so clients do not send it
          #   back.
          #
          #   @return [String, nil]
          optional :session_thread_id, String, nil?: true

          # @!method initialize(id:, input:, name:, processed_at:, evaluated_permission: nil, evaluation: nil, session_thread_id: nil, type: :"agent.custom_tool_use")
          #   Event emitted when the agent calls a custom tool. When `evaluated_permission` is
          #   present, act on it as soon as this event arrives, without waiting for
          #   `session.status_idle`: on `allow`, run the tool and send
          #   `user.custom_tool_result`; on `ask`, send `user.tool_confirmation`; on `deny`,
          #   do not run the tool. The session stays `running` while it has other work to do,
          #   so an idle event for this call can come much later, or never. When
          #   `evaluated_permission` is absent, no decision is shown and the server may have
          #   refused the call: run it only once a `session.status_idle` lists its id in
          #   `stop_reason.event_ids`, even if that takes a long time or never happens. In
          #   either case, the server can close a call before the client answers it, for
          #   example at an interrupt: a result for this event's id that the client did not
          #   send then appears on the thread that made the call. The call is then over: do
          #   not start the tool, stop it if it is running, and send nothing more for this id.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentCustomToolUseEvent}
          #   for more details.
          #
          #   @param id [String] Unique identifier for this event.
          #
          #   @param input [Hash{Symbol=>Object}] Input parameters for the tool call.
          #
          #   @param name [String] Name of the custom tool being called.
          #
          #   @param processed_at [Time] Timestamp when this tool use was processed.
          #
          #   @param evaluated_permission [Symbol, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentEvaluatedPermission] The server's permission decision for this call.
          #
          #   @param evaluation [Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAllow, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAsk, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAuto, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationPreviouslyConfirmed, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAskOnce] Which resolved permission_policy produced evaluated_permission: always_allow…
          #
          #   @param session_thread_id [String, nil] When set, this event was cross-posted from a subagent's thread to surface its…
          #
          #   @param type [Symbol, :"agent.custom_tool_use"]
        end
      end
    end
  end
end
