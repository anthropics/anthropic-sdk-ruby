# typed: strong

module Anthropic
  module Models
    module Beta
      module Sessions
        # Server-sent event in a single thread's stream.
        module BetaManagedAgentsStreamSessionThreadEvents
          extend Anthropic::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Anthropic::Beta::Sessions::BetaManagedAgentsUserMessageEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsUserInterruptEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentCustomToolUseEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentMessageEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentThinkingEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPToolUseEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPToolResultEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolUseEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolResultEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentThreadMessageReceivedEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentThreadMessageSentEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentThreadContextCompactedEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsSessionStatusRescheduledEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsSessionStatusRunningEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsSessionStatusIdleEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsSessionStatusTerminatedEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadCreatedEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationStartEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationEndEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsSpanModelRequestStartEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsSpanModelRequestEndEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsUserDefineOutcomeEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsSessionDeletedEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRunningEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusIdleEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusTerminatedEvent,
                Anthropic::Beta::BetaManagedAgentsUserToolResultEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRescheduledEvent,
                Anthropic::Beta::BetaManagedAgentsSessionUpdatedEvent,
                Anthropic::Beta::BetaManagedAgentsStartEvent,
                Anthropic::Beta::BetaManagedAgentsDeltaEvent,
                Anthropic::Beta::BetaManagedAgentsSystemMessageEvent,
                Anthropic::Beta::BetaManagedAgentsSessionUsageEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadResultEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsUserMCPSkillConfirmationEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunCreatedEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusEndedEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunPhaseStartedEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunPhaseEndedEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusRunningEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusIdleEvent,
                Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunErrorEvent
              )
            end

          module Type
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            USER_MESSAGE =
              T.let(
                :"user.message",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            USER_INTERRUPT =
              T.let(
                :"user.interrupt",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            USER_TOOL_CONFIRMATION =
              T.let(
                :"user.tool_confirmation",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            USER_CUSTOM_TOOL_RESULT =
              T.let(
                :"user.custom_tool_result",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            AGENT_CUSTOM_TOOL_USE =
              T.let(
                :"agent.custom_tool_use",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            AGENT_MESSAGE =
              T.let(
                :"agent.message",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            AGENT_THINKING =
              T.let(
                :"agent.thinking",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            AGENT_MCP_TOOL_USE =
              T.let(
                :"agent.mcp_tool_use",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            AGENT_MCP_TOOL_RESULT =
              T.let(
                :"agent.mcp_tool_result",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            AGENT_TOOL_USE =
              T.let(
                :"agent.tool_use",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            AGENT_TOOL_RESULT =
              T.let(
                :"agent.tool_result",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            AGENT_THREAD_MESSAGE_RECEIVED =
              T.let(
                :"agent.thread_message_received",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            AGENT_THREAD_MESSAGE_SENT =
              T.let(
                :"agent.thread_message_sent",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            AGENT_THREAD_CONTEXT_COMPACTED =
              T.let(
                :"agent.thread_context_compacted",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            SESSION_ERROR =
              T.let(
                :"session.error",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            SESSION_STATUS_RESCHEDULED =
              T.let(
                :"session.status_rescheduled",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            SESSION_STATUS_RUNNING =
              T.let(
                :"session.status_running",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            SESSION_STATUS_IDLE =
              T.let(
                :"session.status_idle",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            SESSION_STATUS_TERMINATED =
              T.let(
                :"session.status_terminated",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            SESSION_THREAD_CREATED =
              T.let(
                :"session.thread_created",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            SPAN_OUTCOME_EVALUATION_START =
              T.let(
                :"span.outcome_evaluation_start",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            SPAN_OUTCOME_EVALUATION_END =
              T.let(
                :"span.outcome_evaluation_end",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            SPAN_MODEL_REQUEST_START =
              T.let(
                :"span.model_request_start",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            SPAN_MODEL_REQUEST_END =
              T.let(
                :"span.model_request_end",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            SPAN_OUTCOME_EVALUATION_ONGOING =
              T.let(
                :"span.outcome_evaluation_ongoing",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            USER_DEFINE_OUTCOME =
              T.let(
                :"user.define_outcome",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            SESSION_DELETED =
              T.let(
                :"session.deleted",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            SESSION_THREAD_STATUS_RUNNING =
              T.let(
                :"session.thread_status_running",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            SESSION_THREAD_STATUS_IDLE =
              T.let(
                :"session.thread_status_idle",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            SESSION_THREAD_STATUS_TERMINATED =
              T.let(
                :"session.thread_status_terminated",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            USER_TOOL_RESULT =
              T.let(
                :"user.tool_result",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            SESSION_THREAD_STATUS_RESCHEDULED =
              T.let(
                :"session.thread_status_rescheduled",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            SESSION_UPDATED =
              T.let(
                :"session.updated",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            EVENT_START =
              T.let(
                :event_start,
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            EVENT_DELTA =
              T.let(
                :event_delta,
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            SYSTEM_MESSAGE =
              T.let(
                :"system.message",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            SESSION_USAGE =
              T.let(
                :"session.usage",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            AGENT_MCP_SKILL_READ =
              T.let(
                :"agent.mcp_skill_read",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            AGENT_MCP_SKILL_READ_RESULT =
              T.let(
                :"agent.mcp_skill_read_result",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            USER_MCP_SKILL_CONFIRMATION =
              T.let(
                :"user.mcp_skill_confirmation",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            WORKFLOW_RUN_CREATED =
              T.let(
                :"workflow_run.created",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            WORKFLOW_RUN_STATUS_ENDED =
              T.let(
                :"workflow_run.status_ended",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            WORKFLOW_RUN_PHASE_STARTED =
              T.let(
                :"workflow_run.phase_started",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            WORKFLOW_RUN_PHASE_ENDED =
              T.let(
                :"workflow_run.phase_ended",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            WORKFLOW_RUN_STATUS_RUNNING =
              T.let(
                :"workflow_run.status_running",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            WORKFLOW_RUN_STATUS_IDLE =
              T.let(
                :"workflow_run.status_idle",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )
            WORKFLOW_RUN_ERROR =
              T.let(
                :"workflow_run.error",
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Variants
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
                Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Type::OrSymbol,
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
                    T.any(
                      Anthropic::Beta::Sessions::BetaManagedAgentsTextBlock::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsRedactedBlock::OrHash
                    )
                  ],
                  T::Array[
                    Anthropic::Beta::BetaManagedAgentsSystemContentBlock::OrHash
                  ]
                ),
              processed_at: T.any(T.nilable(Time), Time),
              session_thread_id: T.any(T.nilable(String), String),
              result:
                T.any(
                  Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent::Result::OrSymbol,
                  String,
                  T.any(
                    Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunResultCompleted::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunResultErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunResultStopped::OrHash
                  )
                ),
              tool_use_id: String,
              deny_message: T.nilable(String),
              custom_tool_use_id: String,
              is_error: T.any(T.nilable(T::Boolean), T::Boolean),
              input: T::Hash[Symbol, T.anything],
              name: String,
              evaluated_permission:
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentEvaluatedPermission::OrSymbol,
              evaluation:
                T.any(
                  T.any(
                    Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAllow::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAsk::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAuto::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationPreviouslyConfirmed::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAskOnce::OrHash
                  ),
                  T.nilable(
                    T.any(
                      Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAllow::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAsk::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAuto::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationPreviouslyConfirmed::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAskOnce::OrHash
                    )
                  )
                ),
              mcp_server_name: String,
              mcp_tool_use_id: String,
              from_session_thread_id: String,
              from_agent_name: T.nilable(String),
              to_session_thread_id: String,
              to_agent_name: T.nilable(String),
              error:
                T.any(
                  T.any(
                    Anthropic::Beta::Sessions::BetaManagedAgentsUnknownErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsModelOverloadedErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsModelRateLimitedErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsModelRequestFailedErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsMCPConnectionFailedErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsMCPAuthenticationFailedErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsBillingErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsCredentialHostUnreachableErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsToolUseLimitReachedErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsCompactionLimitReachedErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryAuthenticationErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryForbiddenErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryNotFoundErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryCheckoutErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsRepositoryCloneErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsMediaDownloadFailedErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsMediaProcessingFailedErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsImageDimensionsTooLargeErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsFileNotFoundErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsMediaRejectedErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillsSkippedErrorObject::OrHash
                  ),
                  T.any(
                    Anthropic::Beta::Sessions::BetaManagedAgentsTimeoutWorkflowRunErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsProgramWorkflowRunErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsUnknownWorkflowRunErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsThreadLimitWorkflowRunErrorObject::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject::OrHash
                  )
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
              workflow_run_id: T.any(T.nilable(String), String),
              iteration: Integer,
              outcome_id: String,
              explanation: String,
              outcome_evaluation_start_id: String,
              usage:
                T.any(
                  Anthropic::Beta::Sessions::BetaManagedAgentsSpanModelUsage::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSessionUsageSnapshot::OrHash
                ),
              model_request_start_id: String,
              model_usage:
                Anthropic::Beta::Sessions::BetaManagedAgentsSpanModelUsage::OrHash,
              description: T.any(String, T.nilable(String)),
              max_iterations: T.nilable(Integer),
              rubric:
                T.any(
                  Anthropic::Beta::Sessions::BetaManagedAgentsFileRubric::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsTextRubric::OrHash
                ),
              agent:
                T.nilable(
                  Anthropic::Beta::BetaManagedAgentsSessionAgent::OrHash
                ),
              budget:
                T.nilable(
                  Anthropic::Beta::BetaManagedAgentsBudgetLimit::OrHash
                ),
              metadata: T::Hash[Symbol, String],
              title: T.nilable(String),
              event:
                T.any(
                  Anthropic::Beta::BetaManagedAgentsAgentMessagePreview::OrHash,
                  Anthropic::Beta::BetaManagedAgentsAgentThinkingPreview::OrHash
                ),
              delta: Anthropic::Beta::BetaManagedAgentsDeltaContent::OrHash,
              event_id: String,
              path: String,
              skill_description: T.nilable(String),
              skill_name: T.nilable(String),
              skill_uri: String,
              skill_version: T.nilable(String),
              mcp_skill_read_id: String,
              decision:
                T.any(
                  Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionAllow::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionDeny::OrHash
                ),
              phases:
                T::Array[
                  Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunPhase::OrHash
                ],
              workflow_run_phase_id: String,
              phase_started_id: String
            ).returns(
              Anthropic::Beta::Sessions::BetaManagedAgentsStreamSessionThreadEvents::Variants
            )
          end
          def self.new(
            type:,
            # Unique identifier for this event.
            id: nil,
            # Array of content blocks comprising the user message.
            content: nil,
            # Timestamp when the agent finished processing this message.
            processed_at: nil,
            # If absent, interrupts every non-archived thread in a multiagent session (or the
            # primary alone in a single-agent session). If present, interrupts only the named
            # thread.
            session_thread_id: nil,
            # The confirmation result: 'allow' or 'deny'.
            result: nil,
            # The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use`
            # event this confirmation answers. That event has `evaluated_permission` `ask`. A
            # `session.status_idle`
            # [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list#beta_managed_agents_session_requires_action.event_ids)
            # `stop_reason.event_ids` field can also list the id, but that event can come much
            # later, or never.
            tool_use_id: nil,
            # Optional message providing context for a 'deny' decision. Only allowed when
            # result is 'deny'.
            deny_message: nil,
            # The id of the `agent.custom_tool_use` event this result corresponds to. A
            # `session.status_idle`
            # [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list#beta_managed_agents_session_requires_action.event_ids)
            # `stop_reason.event_ids` field can also list the id, but that event can come much
            # later, or never.
            custom_tool_use_id: nil,
            # Whether the tool execution resulted in an error.
            is_error: nil,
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
            # Why the run did not finish, or was not created.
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
            # 0-indexed revision cycle. 0 is the first evaluation; 1 is the re-evaluation
            # after the first revision; etc.
            iteration: nil,
            # The `outc_` ID of the outcome being evaluated.
            outcome_id: nil,
            # Human-readable explanation of the verdict. For `needs_revision`, describes which
            # criteria failed and why.
            explanation: nil,
            # The id of the corresponding `span.outcome_evaluation_start` event.
            outcome_evaluation_start_id: nil,
            # Aggregate token usage for this evaluation cycle. Sums across all grader model
            # requests within the cycle.
            usage: nil,
            # The id of the corresponding `span.model_request_start` event.
            model_request_start_id: nil,
            # Token usage for this model request.
            model_usage: nil,
            # What the agent should produce. Copied from the input event.
            description: nil,
            # Evaluate-then-revise cycles before giving up. Default 3, max 20.
            max_iterations: nil,
            # How to grade the outcome. File rubrics are currently resolved to their text
            # content; clients should handle both variants.
            rubric: nil,
            # The session's effective agent configuration after the update. Present only when
            # the update changed `agent` (tools or mcp_servers); when present it is the full
            # materialised snapshot, not a diff.
            agent: nil,
            # The session's budget after the update: the new budget when set or replaced, or
            # null when the update removed it. Present only when the update changed the
            # budget.
            budget: nil,
            # The session's full metadata bag after the update. Present when the update set
            # non-empty metadata; absent when metadata was unchanged or cleared to empty.
            metadata: nil,
            # The session's new title. Present only when the update changed it.
            title: nil,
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
            event_id: nil,
            # Path of the file to read, relative to the directory that contains `SKILL.md`.
            # The file can be `SKILL.md` itself or a supporting file.
            path: nil,
            # Skill description provided by the MCP server. This field is null if the server
            # hasn't listed the skill.
            skill_description: nil,
            # Skill name provided by the MCP server. Multiple skills can have the same name.
            # This field is null if the server hasn't listed the skill.
            skill_name: nil,
            # URI of the skill's `SKILL.md`, which identifies the skill on its server.
            skill_uri: nil,
            # Opaque value that changes when any file in the skill changes. The agent will
            # only receive content from this version. This field is null if the version isn't
            # known yet, such as when the MCP server hasn't listed the skill.
            skill_version: nil,
            # The id of the `agent.mcp_skill_read` event this result corresponds to.
            mcp_skill_read_id: nil,
            # Whether the read was allowed or denied.
            decision: nil,
            # The phases that the run's plan declares, in the plan's order. Can be empty.
            phases: nil,
            # Identifier of the phase, as in `phases` on the run's `workflow_run.created`
            # event.
            workflow_run_phase_id: nil,
            # Identifier of the `workflow_run.phase_started` event that opened the phase.
            phase_started_id: nil
          )
          end
        end
      end
    end
  end
end
