# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          # Server-sent event in a single thread's stream.
          module BetaManagedAgentsStreamBedrockSessionThreadEvents
            extend Anthropic::Internal::Type::Union

            Variants =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserInterruptEvent,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserDefineOutcomeEvent,
                  Anthropic::Beta::BetaManagedAgentsUserToolResultEvent,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSystemMessageEvent,
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentCustomToolUseEvent,
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentMessageEvent,
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentThinkingEvent,
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPToolUseEvent,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentMCPToolResultEvent,
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolUseEvent,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentToolResultEvent,
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentThreadMessageReceivedEvent,
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentThreadMessageSentEvent,
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentThreadContextCompactedEvent,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionStatusRescheduledEvent,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionStatusRunningEvent,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionStatusIdleEvent,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionStatusTerminatedEvent,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadCreatedEvent,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRunningEvent,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusIdleEvent,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusTerminatedEvent,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRescheduledEvent,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionUpdatedEvent,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionDeletedEvent,
                  Anthropic::Beta::BetaManagedAgentsSessionUsageEvent,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentMCPElicitationEvent,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEvent,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSpanModelRequestStartEvent,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSpanModelRequestEndEvent,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationStartEvent,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationEndEvent,
                  Anthropic::Beta::BetaManagedAgentsStartEvent,
                  Anthropic::Beta::BetaManagedAgentsDeltaEvent
                )
              end

            module Type
              extend Anthropic::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              USER_MESSAGE =
                T.let(
                  :"user.message",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              USER_INTERRUPT =
                T.let(
                  :"user.interrupt",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              USER_TOOL_CONFIRMATION =
                T.let(
                  :"user.tool_confirmation",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              USER_CUSTOM_TOOL_RESULT =
                T.let(
                  :"user.custom_tool_result",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              USER_DEFINE_OUTCOME =
                T.let(
                  :"user.define_outcome",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              USER_TOOL_RESULT =
                T.let(
                  :"user.tool_result",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              SYSTEM_MESSAGE =
                T.let(
                  :"system.message",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              AGENT_CUSTOM_TOOL_USE =
                T.let(
                  :"agent.custom_tool_use",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              AGENT_MESSAGE =
                T.let(
                  :"agent.message",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              AGENT_THINKING =
                T.let(
                  :"agent.thinking",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              AGENT_MCP_TOOL_USE =
                T.let(
                  :"agent.mcp_tool_use",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              AGENT_MCP_TOOL_RESULT =
                T.let(
                  :"agent.mcp_tool_result",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              AGENT_TOOL_USE =
                T.let(
                  :"agent.tool_use",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              AGENT_TOOL_RESULT =
                T.let(
                  :"agent.tool_result",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              AGENT_THREAD_MESSAGE_RECEIVED =
                T.let(
                  :"agent.thread_message_received",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              AGENT_THREAD_MESSAGE_SENT =
                T.let(
                  :"agent.thread_message_sent",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              AGENT_THREAD_CONTEXT_COMPACTED =
                T.let(
                  :"agent.thread_context_compacted",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              SESSION_ERROR =
                T.let(
                  :"session.error",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              SESSION_STATUS_RESCHEDULED =
                T.let(
                  :"session.status_rescheduled",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              SESSION_STATUS_RUNNING =
                T.let(
                  :"session.status_running",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              SESSION_STATUS_IDLE =
                T.let(
                  :"session.status_idle",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              SESSION_STATUS_TERMINATED =
                T.let(
                  :"session.status_terminated",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              SESSION_THREAD_CREATED =
                T.let(
                  :"session.thread_created",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              SESSION_THREAD_STATUS_RUNNING =
                T.let(
                  :"session.thread_status_running",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              SESSION_THREAD_STATUS_IDLE =
                T.let(
                  :"session.thread_status_idle",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              SESSION_THREAD_STATUS_TERMINATED =
                T.let(
                  :"session.thread_status_terminated",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              SESSION_THREAD_STATUS_RESCHEDULED =
                T.let(
                  :"session.thread_status_rescheduled",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              SESSION_UPDATED =
                T.let(
                  :"session.updated",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              SESSION_DELETED =
                T.let(
                  :"session.deleted",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              SESSION_USAGE =
                T.let(
                  :"session.usage",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              AGENT_MCP_ELICITATION =
                T.let(
                  :"agent.mcp_elicitation",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              USER_MCP_ELICITATION_RESPONSE =
                T.let(
                  :"user.mcp_elicitation_response",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              SPAN_MODEL_REQUEST_START =
                T.let(
                  :"span.model_request_start",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              SPAN_MODEL_REQUEST_END =
                T.let(
                  :"span.model_request_end",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              SPAN_OUTCOME_EVALUATION_START =
                T.let(
                  :"span.outcome_evaluation_start",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              SPAN_OUTCOME_EVALUATION_ONGOING =
                T.let(
                  :"span.outcome_evaluation_ongoing",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              SPAN_OUTCOME_EVALUATION_END =
                T.let(
                  :"span.outcome_evaluation_end",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              EVENT_START =
                T.let(
                  :event_start,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )
              EVENT_DELTA =
                T.let(
                  :event_delta,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Variants
                ]
              )
            end
            def self.variants
            end

            # Creates a new instance of the variant class whose `type` matches the given
            # value, passing the remaining arguments to its constructor.
            sig do
              params(
                type:
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Type::OrSymbol,
                id: String,
                content:
                  T.any(
                    T::Array[
                      T.any(
                        Anthropic::Beta::Sessions::BetaManagedAgentsTextBlock::OrHash,
                        Anthropic::Beta::Sessions::BetaManagedAgentsImageBlock::OrHash,
                        Anthropic::Beta::Sessions::BetaManagedAgentsDocumentBlock::OrHash,
                        Anthropic::Beta::Sessions::BetaManagedAgentsRedactedBlock::OrHash
                      )
                    ],
                    T::Array[
                      T.any(
                        Anthropic::Beta::Sessions::BetaManagedAgentsTextBlock::OrHash,
                        Anthropic::Beta::Sessions::BetaManagedAgentsImageBlock::OrHash,
                        Anthropic::Beta::Sessions::BetaManagedAgentsDocumentBlock::OrHash,
                        Anthropic::Beta::Sessions::BetaManagedAgentsSearchResultBlock::OrHash
                      )
                    ],
                    T::Array[
                      Anthropic::Beta::BetaManagedAgentsSystemContentBlock::OrHash
                    ],
                    T::Array[
                      T.any(
                        Anthropic::Beta::Sessions::BetaManagedAgentsTextBlock::OrHash,
                        Anthropic::Beta::Sessions::BetaManagedAgentsRedactedBlock::OrHash
                      )
                    ]
                  ),
                sent_by:
                  T.nilable(
                    T.any(
                      Anthropic::Beta::Bedrock::BetaManagedAgentsPersonActor::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsRoleActor::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsIAMUserActor::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsRootUserActor::OrHash
                    )
                  ),
                processed_at: T.any(Time, T.nilable(Time)),
                session_thread_id: T.any(String, T.nilable(String)),
                result:
                  T.any(
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent::Result::OrSymbol,
                    String
                  ),
                tool_use_id: String,
                deny_message: String,
                custom_tool_use_id: String,
                is_error: T.any(T::Boolean, T.nilable(T::Boolean)),
                description: String,
                max_iterations: T.nilable(Integer),
                outcome_id: String,
                rubric:
                  T.any(
                    Anthropic::Beta::Sessions::BetaManagedAgentsFileRubric::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsTextRubric::OrHash
                  ),
                input: T::Hash[Symbol, T.anything],
                name: String,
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
                mcp_server_name: String,
                mcp_tool_use_id: String,
                from_session_thread_id: String,
                from_agent_name: T.nilable(String),
                to_session_thread_id: String,
                to_agent_name: T.nilable(String),
                error:
                  T.any(
                    Anthropic::Beta::Sessions::BetaManagedAgentsUnknownErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsModelOverloadedErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsModelRateLimitedErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsModelRequestFailedErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsMCPConnectionFailedErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsMCPAuthenticationFailedErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsToolUseLimitReachedErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsCompactionLimitReachedErrorObject::OrHash,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsS3AccessDeniedErrorObject::OrHash,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsS3NotFoundErrorObject::OrHash,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsS3MountErrorObject::OrHash,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsS3CopyErrorObject::OrHash,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsMountPathConflictErrorObject::OrHash,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsWorkingDirectoryErrorObject::OrHash
                  ),
                stop_details:
                  T.nilable(
                    Anthropic::Beta::Sessions::BetaManagedAgentsSessionRefusalStopDetails::OrHash
                  ),
                stop_reason:
                  T.any(
                    Anthropic::Beta::Sessions::BetaManagedAgentsSessionEndTurn::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsSessionRequiresAction::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsSessionRetriesExhausted::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsSessionBudgetReached::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsSessionRefusal::OrHash
                  ),
                agent_name: String,
                workflow_run_id: T.nilable(String),
                agent:
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgent::OrHash,
                budget:
                  T.nilable(
                    Anthropic::Beta::BetaManagedAgentsBudgetLimit::OrHash
                  ),
                metadata: T::Hash[Symbol, String],
                title: String,
                usage:
                  T.any(
                    Anthropic::Beta::Sessions::BetaManagedAgentsSessionUsageSnapshot::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsSpanModelUsage::OrHash
                  ),
                request:
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationURLRequest::OrHash,
                mcp_elicitation_id: String,
                response:
                  T.any(
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationAccept::OrHash,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationDecline::OrHash,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationCancel::OrHash
                  ),
                model_request_start_id: String,
                model_usage:
                  Anthropic::Beta::Sessions::BetaManagedAgentsSpanModelUsage::OrHash,
                iteration: Integer,
                explanation: String,
                outcome_evaluation_start_id: String,
                event:
                  T.any(
                    Anthropic::Beta::BetaManagedAgentsAgentMessagePreview::OrHash,
                    Anthropic::Beta::BetaManagedAgentsAgentThinkingPreview::OrHash
                  ),
                delta: Anthropic::Beta::BetaManagedAgentsDeltaContent::OrHash,
                event_id: String
              ).returns(
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionThreadEvents::Variants
              )
            end
            def self.new(
              type:,
              # Unique identifier for this event.
              id: nil,
              # Array of content blocks comprising the user message.
              content: nil,
              # The caller that sent this event. Null when no sender was recorded.
              sent_by: nil,
              # Timestamp when the agent finished processing this message. Omitted while the
              # event is queued.
              processed_at: nil,
              # If absent, interrupts every non-archived thread in a multiagent session (or the
              # primary alone in a single-agent session). If present, interrupts only the named
              # thread.
              session_thread_id: nil,
              # The confirmation result: 'allow' or 'deny'.
              result: nil,
              # The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use`
              # event this confirmation answers. That event has `evaluated_permission` `ask`. A
              # `session.status_idle` event's `stop_reason.event_ids` field can also list the
              # id, but that event can come much later, or never.
              tool_use_id: nil,
              # Message providing context for a 'deny' decision.
              deny_message: nil,
              # The id of the `agent.custom_tool_use` event this result corresponds to. A
              # `session.status_idle` event's `stop_reason.event_ids` field can also list the
              # id, but that event can come much later, or never.
              custom_tool_use_id: nil,
              # Whether the tool execution resulted in an error.
              is_error: nil,
              # What the agent should produce. Copied from the input event.
              description: nil,
              # Evaluate-then-revise cycles before giving up. Null when the input event set
              # none.
              max_iterations: nil,
              # Server-generated `outc_` ID for this outcome. Referenced by
              # `span.outcome_evaluation_*` events and the session's `outcome_evaluations` list.
              outcome_id: nil,
              # How to grade the outcome.
              rubric: nil,
              # Input parameters for the tool call.
              input: nil,
              # Name of the custom tool being called.
              name: nil,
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
              # Name of the MCP server providing the tool.
              mcp_server_name: nil,
              # The id of the `agent.mcp_tool_use` event this result corresponds to.
              mcp_tool_use_id: nil,
              # Public `sthr_` ID of the thread that sent the message.
              from_session_thread_id: nil,
              # Name of the callable agent this message came from. Absent when received from the
              # primary agent.
              from_agent_name: nil,
              # Public `sthr_` ID of the thread the message was sent to.
              to_session_thread_id: nil,
              # Name of the callable agent this message was sent to. Absent when sent to the
              # primary agent.
              to_agent_name: nil,
              error: nil,
              # Structured information about why the session stopped. `null` when there is
              # nothing more to report.
              stop_details: nil,
              stop_reason: nil,
              # Name of the callable agent the thread runs.
              agent_name: nil,
              # Identifier of the workflow run that created the thread, or `null` for any other
              # thread.
              workflow_run_id: nil,
              # The session's effective agent configuration after the update. Present only when
              # the update changed `agent` (tools or mcp_servers); when present it is the full
              # materialised snapshot, not a diff.
              agent: nil,
              # The session's budget after the update: the new budget when set or replaced, or
              # null when the update removed it. Present only when the update changed the
              # budget.
              budget: nil,
              # The session's full metadata after the update, when this field has entries. If
              # the field is absent or `{}`, the metadata did not change or was cleared. To get
              # the metadata, read the session.
              metadata: nil,
              # The session's new title. Present only when the update changed it.
              title: nil,
              # The session's cumulative usage at the snapshot time.
              usage: nil,
              # What the MCP server asks the person to do.
              request: nil,
              # The id of the `agent.mcp_elicitation` event that this answers.
              mcp_elicitation_id: nil,
              # The answer. More types can be added: if you read a type that you do not
              # recognize, treat the elicitation as answered.
              response: nil,
              # The id of the corresponding `span.model_request_start` event.
              model_request_start_id: nil,
              # Token usage for this model request.
              model_usage: nil,
              # 0-indexed revision cycle. 0 is the first evaluation; 1 is the re-evaluation
              # after the first revision; etc.
              iteration: nil,
              # Human-readable explanation of the verdict. For `needs_revision`, describes which
              # criteria failed and why.
              explanation: nil,
              # The id of the corresponding `span.outcome_evaluation_start` event.
              outcome_evaluation_start_id: nil,
              # The previewed event's type and id. The event type determines which delta types
              # the preview's event_delta events carry: agent.message events stream
              # content_delta fragments; agent.thinking previews are start-only — no deltas
              # follow, and the buffered agent.thinking with the same id concludes them.
              event: nil,
              # One fragment of the previewed event. The delta type is named for the previewed
              # event's field it streams into: agent.message events stream content_delta
              # fragments, each a partial element of the content array.
              delta: nil,
              # The id of the event being previewed. Matches event.id on the corresponding
              # event_start and the buffered event that reconciles the preview.
              event_id: nil
            )
            end
          end
        end
      end
    end
  end
end
