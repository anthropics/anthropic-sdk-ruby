# typed: strong

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsAgentCustomToolUseEvent < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentCustomToolUseEvent,
                Anthropic::Internal::AnyHash
              )
            end

          # Unique identifier for this event.
          sig { returns(String) }
          attr_accessor :id

          # Input parameters for the tool call.
          sig { returns(T::Hash[Symbol, T.anything]) }
          attr_accessor :input

          # Name of the custom tool being called.
          sig { returns(String) }
          attr_accessor :name

          # Timestamp when this tool use was processed.
          sig { returns(Time) }
          attr_accessor :processed_at

          sig { returns(Symbol) }
          attr_accessor :type

          # The server's permission decision for this call. allow: the call waits for the
          # client to run the tool and send `user.custom_tool_result`. ask: the call waits
          # for a `user.tool_confirmation` naming this event's id; if the client allows the
          # call, it then runs the tool and sends `user.custom_tool_result` for the same id,
          # and no new `agent.custom_tool_use` event comes for it. deny: the call is not for
          # the client to run; the server closes it with an error result itself, and any
          # result the client sends for this id has no effect. Can be absent, for example on
          # events recorded before custom tools carried a permission policy. An absent value
          # is not a decision, and the server may have refused the call: run such a call
          # only once a `session.status_idle` lists its id in `stop_reason.event_ids`. If
          # `evaluated_permission` is present, do not wait for an idle event.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentEvaluatedPermission::TaggedSymbol
              )
            )
          end
          attr_reader :evaluated_permission

          sig do
            params(
              evaluated_permission:
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentEvaluatedPermission::OrSymbol
            ).void
          end
          attr_writer :evaluated_permission

          # Which resolved permission_policy produced evaluated_permission: always_allow,
          # always_ask, or auto (with the server's per-invocation judgement). Absent when
          # evaluated_permission is absent, and when the server refused the call before any
          # policy applied (for example, the tool was removed from the session); such a
          # refusal has evaluated_permission deny.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluation::Variants
              )
            )
          end
          attr_reader :evaluation

          sig do
            params(
              evaluation:
                T.any(
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAllow::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAsk::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAuto::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationPreviouslyConfirmed::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAskOnce::OrHash
                )
            ).void
          end
          attr_writer :evaluation

          # When set, this event was cross-posted from a subagent's thread to surface its
          # custom tool use on the primary thread's stream. Empty on the thread's own
          # events. Informational only: the server routes the matching
          # `user.custom_tool_result` by `custom_tool_use_id`, so clients do not send it
          # back.
          sig { returns(T.nilable(String)) }
          attr_accessor :session_thread_id

          # Event emitted when the agent calls a custom tool. When `evaluated_permission` is
          # present, act on it as soon as this event arrives, without waiting for
          # `session.status_idle`: on `allow`, run the tool and send
          # `user.custom_tool_result`; on `ask`, send `user.tool_confirmation`; on `deny`,
          # do not run the tool. The session stays `running` while it has other work to do,
          # so an idle event for this call can come much later, or never. When
          # `evaluated_permission` is absent, no decision is shown and the server may have
          # refused the call: run it only once a `session.status_idle` lists its id in
          # `stop_reason.event_ids`, even if that takes a long time or never happens. In
          # either case, the server can close a call before the client answers it, for
          # example at an interrupt: a result for this event's id that the client did not
          # send then appears on the thread that made the call. The call is then over: do
          # not start the tool, stop it if it is running, and send nothing more for this id.
          sig do
            params(
              id: String,
              input: T::Hash[Symbol, T.anything],
              name: String,
              processed_at: Time,
              evaluated_permission:
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentEvaluatedPermission::OrSymbol,
              evaluation:
                T.any(
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAllow::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAsk::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAuto::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationPreviouslyConfirmed::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAskOnce::OrHash
                ),
              session_thread_id: T.nilable(String),
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Unique identifier for this event.
            id:,
            # Input parameters for the tool call.
            input:,
            # Name of the custom tool being called.
            name:,
            # Timestamp when this tool use was processed.
            processed_at:,
            # The server's permission decision for this call. allow: the call waits for the
            # client to run the tool and send `user.custom_tool_result`. ask: the call waits
            # for a `user.tool_confirmation` naming this event's id; if the client allows the
            # call, it then runs the tool and sends `user.custom_tool_result` for the same id,
            # and no new `agent.custom_tool_use` event comes for it. deny: the call is not for
            # the client to run; the server closes it with an error result itself, and any
            # result the client sends for this id has no effect. Can be absent, for example on
            # events recorded before custom tools carried a permission policy. An absent value
            # is not a decision, and the server may have refused the call: run such a call
            # only once a `session.status_idle` lists its id in `stop_reason.event_ids`. If
            # `evaluated_permission` is present, do not wait for an idle event.
            evaluated_permission: nil,
            # Which resolved permission_policy produced evaluated_permission: always_allow,
            # always_ask, or auto (with the server's per-invocation judgement). Absent when
            # evaluated_permission is absent, and when the server refused the call before any
            # policy applied (for example, the tool was removed from the session); such a
            # refusal has evaluated_permission deny.
            evaluation: nil,
            # When set, this event was cross-posted from a subagent's thread to surface its
            # custom tool use on the primary thread's stream. Empty on the thread's own
            # events. Informational only: the server routes the matching
            # `user.custom_tool_result` by `custom_tool_use_id`, so clients do not send it
            # back.
            session_thread_id: nil,
            type: :"agent.custom_tool_use"
          )
          end

          sig do
            override.returns(
              {
                id: String,
                input: T::Hash[Symbol, T.anything],
                name: String,
                processed_at: Time,
                type: Symbol,
                evaluated_permission:
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentEvaluatedPermission::TaggedSymbol,
                evaluation:
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluation::Variants,
                session_thread_id: T.nilable(String)
              }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
