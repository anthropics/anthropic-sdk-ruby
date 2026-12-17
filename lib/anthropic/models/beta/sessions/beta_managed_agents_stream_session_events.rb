# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Sessions
        # Server-sent event in the session stream.
        #
        # @see Anthropic::Resources::Beta::Sessions::Events#stream_events
        module BetaManagedAgentsStreamSessionEvents
          extend Anthropic::Internal::Type::Union

          discriminator :type

          # A user message event in the session conversation.
          variant :"user.message", -> { Anthropic::Beta::Sessions::BetaManagedAgentsUserMessageEvent }

          # An interrupt event that pauses agent execution and returns control to the user.
          variant :"user.interrupt", -> { Anthropic::Beta::Sessions::BetaManagedAgentsUserInterruptEvent }

          # A tool confirmation event that approves or denies a pending tool execution.
          variant :"user.tool_confirmation",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent }

          # Event sent by the client providing the result of a custom tool execution.
          variant :"user.custom_tool_result",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEvent }

          # Event emitted when the agent calls a custom tool. When `evaluated_permission` is present, act on it as soon as this event arrives, without waiting for `session.status_idle`: on `allow`, run the tool and send `user.custom_tool_result`; on `ask`, send `user.tool_confirmation`; on `deny`, do not run the tool. The session stays `running` while it has other work to do, so an idle event for this call can come much later, or never. When `evaluated_permission` is absent, no decision is shown and the server may have refused the call: run it only once a `session.status_idle` lists its id in `stop_reason.event_ids`, even if that takes a long time or never happens. In either case, the server can close a call before the client answers it, for example at an interrupt: a result for this event's id that the client did not send then appears on the thread that made the call. The call is then over: do not start the tool, stop it if it is running, and send nothing more for this id.
          variant :"agent.custom_tool_use",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsAgentCustomToolUseEvent }

          # An agent response event in the session conversation.
          variant :"agent.message", -> { Anthropic::Beta::Sessions::BetaManagedAgentsAgentMessageEvent }

          # Indicates the agent is making forward progress via extended thinking. A progress signal, not a content carrier.
          variant :"agent.thinking", -> { Anthropic::Beta::Sessions::BetaManagedAgentsAgentThinkingEvent }

          # Event emitted when the agent invokes a tool provided by an MCP server.
          variant :"agent.mcp_tool_use",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPToolUseEvent }

          # Event representing the result of an MCP tool execution.
          variant :"agent.mcp_tool_result",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPToolResultEvent }

          # Event emitted when the agent invokes a built-in agent tool.
          variant :"agent.tool_use", -> { Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolUseEvent }

          # Event representing the result of an agent tool execution.
          variant :"agent.tool_result",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolResultEvent }

          # Delivery event written to the target thread's input stream when an agent-to-agent message arrives.
          variant :"agent.thread_message_received",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsAgentThreadMessageReceivedEvent }

          # Observability event emitted to the sender's output stream when an agent-to-agent message is sent.
          variant :"agent.thread_message_sent",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsAgentThreadMessageSentEvent }

          # Indicates that context compaction (summarization) occurred during the session.
          variant :"agent.thread_context_compacted",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsAgentThreadContextCompactedEvent }

          # An error event indicating a problem occurred during session execution.
          variant :"session.error", -> { Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent }

          # Indicates the session is recovering from an error state and is rescheduled for execution.
          variant :"session.status_rescheduled",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsSessionStatusRescheduledEvent }

          # Indicates the session is actively running and the agent is working.
          variant :"session.status_running",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsSessionStatusRunningEvent }

          # Indicates the agent has paused and is awaiting user input.
          variant :"session.status_idle",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsSessionStatusIdleEvent }

          # Indicates the session has terminated, either due to an error or completion.
          variant :"session.status_terminated",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsSessionStatusTerminatedEvent }

          # Emitted when a child thread is created. Written to the parent thread's output stream so clients observing the session see child creation.
          variant :"session.thread_created",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadCreatedEvent }

          # Emitted when an outcome evaluation cycle begins.
          variant :"span.outcome_evaluation_start",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationStartEvent }

          # Emitted when an outcome evaluation cycle completes. Carries the verdict and aggregate token usage. A verdict of `needs_revision` means another evaluation cycle follows; `satisfied`, `max_iterations_reached`, `failed`, or `interrupted` are terminal — no further evaluation cycles follow.
          variant :"span.outcome_evaluation_end",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationEndEvent }

          # Emitted when a model request is initiated by the agent.
          variant :"span.model_request_start",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsSpanModelRequestStartEvent }

          # Emitted when a model request completes.
          variant :"span.model_request_end",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsSpanModelRequestEndEvent }

          # Periodic heartbeat emitted while an outcome evaluation cycle is in progress. Distinguishes 'evaluation is actively running' from 'evaluation is stuck' between the corresponding `span.outcome_evaluation_start` and `span.outcome_evaluation_end` events.
          variant :"span.outcome_evaluation_ongoing",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent }

          # Echo of a `user.define_outcome` input event. Carries the server-generated `outcome_id` that subsequent `span.outcome_evaluation_*` events reference.
          variant :"user.define_outcome",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsUserDefineOutcomeEvent }

          # Emitted when a session has been deleted. Terminates any active event stream — no further events will be emitted for this session.
          variant :"session.deleted", -> { Anthropic::Beta::Sessions::BetaManagedAgentsSessionDeletedEvent }

          # A session thread has begun executing. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.
          variant :"session.thread_status_running",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRunningEvent }

          # A session thread has yielded and is awaiting input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.
          variant :"session.thread_status_idle",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusIdleEvent }

          # A session thread has terminated and will accept no further input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.
          variant :"session.thread_status_terminated",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusTerminatedEvent }

          # Event sent by the client providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.
          variant :"user.tool_result", -> { Anthropic::Beta::BetaManagedAgentsUserToolResultEvent }

          # A session thread hit a transient error and is retrying automatically. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.
          variant :"session.thread_status_rescheduled",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRescheduledEvent }

          # Emitted when an UpdateSession request changed at least one field. Carries only the fields that changed; absent fields were not part of the update. The new configuration applies from the next turn.
          variant :"session.updated", -> { Anthropic::Beta::BetaManagedAgentsSessionUpdatedEvent }

          # Opens a preview of a buffered event. Carries the previewed event's type and id only. Followed by zero or more event_delta events with the same event id, normally concluded by the buffered event carrying that id. If the producing model request ends without that event (an error or interrupt mid-stream), its terminal span.model_request_end closes the preview. Only sent on stream connections that opt in via event_deltas; never appears in event history.
          variant :event_start, -> { Anthropic::Beta::BetaManagedAgentsStartEvent }

          # An incremental update to an event that is still being streamed. Deltas are best-effort and may stop early; when the buffered event with id == event_id is produced it carries the complete content. A model request that ends early (an error or interrupt) produces no buffered event — its terminal span.model_request_end closes the preview. Only sent on stream connections that opt in via event_deltas; never appears in event history.
          variant :event_delta, -> { Anthropic::Beta::BetaManagedAgentsDeltaEvent }

          # A mid-conversation system message event. Carries system-role content that is appended to the session as a `role: "system"` turn.
          variant :"system.message", -> { Anthropic::Beta::BetaManagedAgentsSystemMessageEvent }

          # Periodic snapshot of the session's cumulative usage and tracked list cost.
          variant :"session.usage", -> { Anthropic::Beta::BetaManagedAgentsSessionUsageEvent }

          # Event emitted when the agent asks to read one file of a skill from an MCP server.
          variant :"agent.mcp_skill_read",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadEvent }

          # Event representing the result of reading one file of a skill from an MCP server.
          variant :"agent.mcp_skill_read_result",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadResultEvent }

          # An event that approves or denies the agent's pending request to read a skill from an MCP server.
          variant :"user.mcp_skill_confirmation",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsUserMCPSkillConfirmationEvent }

          # A workflow run was created. A workflow run is background work that the session's agent starts. Emitted once per run, before the run's other `workflow_run.*` events.
          variant :"workflow_run.created",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunCreatedEvent }

          # A workflow run ended. Emitted once per run, as the last of the run's `workflow_run.*` events.
          variant :"workflow_run.status_ended",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusEndedEvent }

          # A workflow run's plan entered a phase.
          variant :"workflow_run.phase_started",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunPhaseStartedEvent }

          # A workflow run's plan left a phase, or the run's end closed it. Emitted once for every `workflow_run.phase_started` event, before the run's `workflow_run.status_ended` event. The event does not say whether the plan finished the phase's work, or why it left.
          variant :"workflow_run.phase_ended",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunPhaseEndedEvent }

          # A workflow run is running. Emitted when the run starts to execute, and each time it resumes after being idle. A run that starts idle emits `workflow_run.status_idle` first.
          variant :"workflow_run.status_running",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusRunningEvent }

          # A workflow run is idle. Emitted each time the run goes idle, whatever the cause. If the run ends while idle, no `workflow_run.status_running` comes between this event and its `workflow_run.status_ended`.
          variant :"workflow_run.status_idle",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusIdleEvent }

          # A workflow run met an error, or an error kept a run from being created. A run that ends with a `result.type` of `error` emits this event before its `workflow_run.status_ended`, with the same `error`.
          variant :"workflow_run.error",
                  -> { Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunErrorEvent }

          module Type
            extend Anthropic::Internal::Type::Enum

            USER_MESSAGE = :"user.message"
            USER_INTERRUPT = :"user.interrupt"
            USER_TOOL_CONFIRMATION = :"user.tool_confirmation"
            USER_CUSTOM_TOOL_RESULT = :"user.custom_tool_result"
            AGENT_CUSTOM_TOOL_USE = :"agent.custom_tool_use"
            AGENT_MESSAGE = :"agent.message"
            AGENT_THINKING = :"agent.thinking"
            AGENT_MCP_TOOL_USE = :"agent.mcp_tool_use"
            AGENT_MCP_TOOL_RESULT = :"agent.mcp_tool_result"
            AGENT_TOOL_USE = :"agent.tool_use"
            AGENT_TOOL_RESULT = :"agent.tool_result"
            AGENT_THREAD_MESSAGE_RECEIVED = :"agent.thread_message_received"
            AGENT_THREAD_MESSAGE_SENT = :"agent.thread_message_sent"
            AGENT_THREAD_CONTEXT_COMPACTED = :"agent.thread_context_compacted"
            SESSION_ERROR = :"session.error"
            SESSION_STATUS_RESCHEDULED = :"session.status_rescheduled"
            SESSION_STATUS_RUNNING = :"session.status_running"
            SESSION_STATUS_IDLE = :"session.status_idle"
            SESSION_STATUS_TERMINATED = :"session.status_terminated"
            SESSION_THREAD_CREATED = :"session.thread_created"
            SPAN_OUTCOME_EVALUATION_START = :"span.outcome_evaluation_start"
            SPAN_OUTCOME_EVALUATION_END = :"span.outcome_evaluation_end"
            SPAN_MODEL_REQUEST_START = :"span.model_request_start"
            SPAN_MODEL_REQUEST_END = :"span.model_request_end"
            SPAN_OUTCOME_EVALUATION_ONGOING = :"span.outcome_evaluation_ongoing"
            USER_DEFINE_OUTCOME = :"user.define_outcome"
            SESSION_DELETED = :"session.deleted"
            SESSION_THREAD_STATUS_RUNNING = :"session.thread_status_running"
            SESSION_THREAD_STATUS_IDLE = :"session.thread_status_idle"
            SESSION_THREAD_STATUS_TERMINATED = :"session.thread_status_terminated"
            USER_TOOL_RESULT = :"user.tool_result"
            SESSION_THREAD_STATUS_RESCHEDULED = :"session.thread_status_rescheduled"
            SESSION_UPDATED = :"session.updated"
            EVENT_START = :event_start
            EVENT_DELTA = :event_delta
            SYSTEM_MESSAGE = :"system.message"
            SESSION_USAGE = :"session.usage"
            AGENT_MCP_SKILL_READ = :"agent.mcp_skill_read"
            AGENT_MCP_SKILL_READ_RESULT = :"agent.mcp_skill_read_result"
            USER_MCP_SKILL_CONFIRMATION = :"user.mcp_skill_confirmation"
            WORKFLOW_RUN_CREATED = :"workflow_run.created"
            WORKFLOW_RUN_STATUS_ENDED = :"workflow_run.status_ended"
            WORKFLOW_RUN_PHASE_STARTED = :"workflow_run.phase_started"
            WORKFLOW_RUN_PHASE_ENDED = :"workflow_run.phase_ended"
            WORKFLOW_RUN_STATUS_RUNNING = :"workflow_run.status_running"
            WORKFLOW_RUN_STATUS_IDLE = :"workflow_run.status_idle"
            WORKFLOW_RUN_ERROR = :"workflow_run.error"

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @!method self.variants
          #   @return [Array(Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserMessageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserInterruptEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentCustomToolUseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMessageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThinkingEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMCPToolUseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMCPToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolUseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadMessageReceivedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadMessageSentEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadContextCompactedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionErrorEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusRescheduledEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusTerminatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadCreatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationStartEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationEndEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelRequestStartEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelRequestEndEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserDefineOutcomeEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionDeletedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusTerminatedEvent, Anthropic::Models::Beta::BetaManagedAgentsUserToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRescheduledEvent, Anthropic::Models::Beta::BetaManagedAgentsSessionUpdatedEvent, Anthropic::Models::Beta::BetaManagedAgentsStartEvent, Anthropic::Models::Beta::BetaManagedAgentsDeltaEvent, Anthropic::Models::Beta::BetaManagedAgentsSystemMessageEvent, Anthropic::Models::Beta::BetaManagedAgentsSessionUsageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserMCPSkillConfirmationEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunCreatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusEndedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunPhaseStartedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunPhaseEndedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunErrorEvent)]

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Sessions::BetaManagedAgentsStreamSessionEvents} for
          # more details.
          #
          # @param type [Symbol, Anthropic::Models::Beta::Sessions::BetaManagedAgentsStreamSessionEvents::Type, String]
          #
          # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
          #
          #   @option args [String] :id Unique identifier for this event.
          #
          #   @option args [Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsImageBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsDocumentBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRedactedBlock>, Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsImageBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsDocumentBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSearchResultBlock>, Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRedactedBlock>, Array<Anthropic::Models::Beta::BetaManagedAgentsSystemContentBlock>] :content Array of content blocks comprising the user message.
          #
          #   @option args [Time, nil, Time] :processed_at Timestamp when the agent finished processing this message.
          #
          #   @option args [String, nil, String] :session_thread_id If absent, interrupts every non-archived thread in a multiagent session (or the…
          #
          #   @option args [Symbol, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent::Result, String, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunResultCompleted, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunResultErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunResultStopped] :result The confirmation result: 'allow' or 'deny'.
          #
          #   @option args [String] :tool_use_id The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use`…
          #
          #   @option args [String, nil] :deny_message Optional message providing context for a 'deny' decision.
          #
          #   @option args [String] :custom_tool_use_id The id of the `agent.custom_tool_use` event this result corresponds to.
          #
          #   @option args [Boolean, nil, Boolean] :is_error Whether the tool execution resulted in an error.
          #
          #   @option args [Hash{Symbol=>Object}] :input Input parameters for the tool call.
          #
          #   @option args [String] :name Name of the custom tool being called.
          #
          #   @option args [Symbol, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentEvaluatedPermission] :evaluated_permission The server's permission decision for this call.
          #
          #   @option args [Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAllow, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAsk, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAuto, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationPreviouslyConfirmed, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAskOnce, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAllow, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAsk, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAuto, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationPreviouslyConfirmed, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAskOnce, nil] :evaluation Which resolved permission_policy produced evaluated_permission: always_allow…
          #
          #   @option args [String] :mcp_server_name Name of the MCP server providing the tool.
          #
          #   @option args [String] :mcp_tool_use_id The id of the `agent.mcp_tool_use` event this result corresponds to.
          #
          #   @option args [String] :from_session_thread_id Public `sthr_` ID of the thread that sent the message.
          #
          #   @option args [String, nil] :from_agent_name Name of the callable agent this message came from.
          #
          #   @option args [String] :to_session_thread_id Public `sthr_` ID of the thread the message was sent to.
          #
          #   @option args [String, nil] :to_agent_name Name of the callable agent this message was sent to.
          #
          #   @option args [Anthropic::Models::Beta::Sessions::BetaManagedAgentsUnknownErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelOverloadedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelRateLimitedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelRequestFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPConnectionFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPAuthenticationFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsBillingErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsCredentialHostUnreachableErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsToolUseLimitReachedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsCompactionLimitReachedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryAuthenticationErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryForbiddenErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryNotFoundErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryCheckoutErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRepositoryCloneErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMediaDownloadFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMediaProcessingFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsImageDimensionsTooLargeErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsFileNotFoundErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMediaRejectedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillsSkippedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsTimeoutWorkflowRunErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsProgramWorkflowRunErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUnknownWorkflowRunErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsThreadLimitWorkflowRunErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMaxWorkflowRunsWorkflowRunErrorObject] :error Why the run did not finish, or was not created.
          #
          #   @option args [Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionRefusalStopDetails, nil] :stop_details Structured information about why the session stopped.
          #
          #   @option args [Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionEndTurn, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionRequiresAction, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionRetriesExhausted, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionBudgetReached, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionRefusal] :stop_reason
          #
          #   @option args [String] :agent_name Name of the callable agent the thread runs.
          #
          #   @option args [String, nil, String] :workflow_run_id Identifier of the workflow run that created the thread, or `null` for any other…
          #
          #   @option args [Integer] :iteration 0-indexed revision cycle.
          #
          #   @option args [String] :outcome_id The `outc_` ID of the outcome being evaluated.
          #
          #   @option args [String] :explanation Human-readable explanation of the verdict.
          #
          #   @option args [String] :outcome_evaluation_start_id The id of the corresponding `span.outcome_evaluation_start` event.
          #
          #   @option args [Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelUsage, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionUsageSnapshot] :usage Aggregate token usage for this evaluation cycle.
          #
          #   @option args [String] :model_request_start_id The id of the corresponding `span.model_request_start` event.
          #
          #   @option args [Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelUsage] :model_usage Token usage for this model request.
          #
          #   @option args [String, String, nil] :description What the agent should produce. Copied from the input event.
          #
          #   @option args [Integer, nil] :max_iterations Evaluate-then-revise cycles before giving up. Default 3, max 20.
          #
          #   @option args [Anthropic::Models::Beta::Sessions::BetaManagedAgentsFileRubric, Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextRubric] :rubric How to grade the outcome.
          #
          #   @option args [Anthropic::Models::Beta::BetaManagedAgentsSessionAgent, nil] :agent The session's effective agent configuration after the update.
          #
          #   @option args [Anthropic::Models::Beta::BetaManagedAgentsBudgetLimit, nil] :budget The session's budget after the update: the new budget when set or replaced, or…
          #
          #   @option args [Hash{Symbol=>String}] :metadata The session's full metadata bag after the update.
          #
          #   @option args [String, nil] :title The session's new title. Present only when the update changed it.
          #
          #   @option args [Anthropic::Models::Beta::BetaManagedAgentsAgentMessagePreview, Anthropic::Models::Beta::BetaManagedAgentsAgentThinkingPreview] :event The previewed event's type and id.
          #
          #   @option args [Anthropic::Models::Beta::BetaManagedAgentsDeltaContent] :delta One fragment of the previewed event.
          #
          #   @option args [String] :event_id The id of the event being previewed.
          #
          #   @option args [String] :path Path of the file to read, relative to the directory that contains `SKILL.md`.
          #
          #   @option args [String, nil] :skill_description Skill description provided by the MCP server.
          #
          #   @option args [String, nil] :skill_name Skill name provided by the MCP server. Multiple skills can have the same name.
          #
          #   @option args [String] :skill_uri URI of the skill's `SKILL.md`, which identifies the skill on its server.
          #
          #   @option args [String, nil] :skill_version Opaque value that changes when any file in the skill changes.
          #
          #   @option args [String] :mcp_skill_read_id The id of the `agent.mcp_skill_read` event this result corresponds to.
          #
          #   @option args [Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionAllow, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionDeny] :decision Whether the read was allowed or denied.
          #
          #   @option args [Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunPhase>] :phases The phases that the run's plan declares, in the plan's order. Can be empty.
          #
          #   @option args [String] :workflow_run_phase_id Identifier of the phase, as in `phases` on the run's `workflow_run.created`…
          #
          #   @option args [String] :phase_started_id Identifier of the `workflow_run.phase_started` event that opened the phase.
          #
          # @raise [ArgumentError]
          # @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserMessageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserInterruptEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentCustomToolUseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMessageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThinkingEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMCPToolUseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMCPToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolUseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadMessageReceivedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadMessageSentEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadContextCompactedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionErrorEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusRescheduledEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusTerminatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadCreatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationStartEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationEndEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelRequestStartEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelRequestEndEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserDefineOutcomeEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionDeletedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusTerminatedEvent, Anthropic::Models::Beta::BetaManagedAgentsUserToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRescheduledEvent, Anthropic::Models::Beta::BetaManagedAgentsSessionUpdatedEvent, Anthropic::Models::Beta::BetaManagedAgentsStartEvent, Anthropic::Models::Beta::BetaManagedAgentsDeltaEvent, Anthropic::Models::Beta::BetaManagedAgentsSystemMessageEvent, Anthropic::Models::Beta::BetaManagedAgentsSessionUsageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserMCPSkillConfirmationEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunCreatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusEndedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunPhaseStartedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunPhaseEndedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsWorkflowRunErrorEvent]
          def self.new(type:, **args)
            case type.to_sym
            when :"user.message"
              Anthropic::Beta::Sessions::BetaManagedAgentsUserMessageEvent.new(**args)
            when :"user.interrupt"
              Anthropic::Beta::Sessions::BetaManagedAgentsUserInterruptEvent.new(**args)
            when :"user.tool_confirmation"
              Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent.new(**args)
            when :"user.custom_tool_result"
              Anthropic::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEvent.new(**args)
            when :"agent.custom_tool_use"
              Anthropic::Beta::Sessions::BetaManagedAgentsAgentCustomToolUseEvent.new(**args)
            when :"agent.message"
              Anthropic::Beta::Sessions::BetaManagedAgentsAgentMessageEvent.new(**args)
            when :"agent.thinking"
              Anthropic::Beta::Sessions::BetaManagedAgentsAgentThinkingEvent.new(**args)
            when :"agent.mcp_tool_use"
              Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPToolUseEvent.new(**args)
            when :"agent.mcp_tool_result"
              Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPToolResultEvent.new(**args)
            when :"agent.tool_use"
              Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolUseEvent.new(**args)
            when :"agent.tool_result"
              Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolResultEvent.new(**args)
            when :"agent.thread_message_received"
              Anthropic::Beta::Sessions::BetaManagedAgentsAgentThreadMessageReceivedEvent.new(**args)
            when :"agent.thread_message_sent"
              Anthropic::Beta::Sessions::BetaManagedAgentsAgentThreadMessageSentEvent.new(**args)
            when :"agent.thread_context_compacted"
              Anthropic::Beta::Sessions::BetaManagedAgentsAgentThreadContextCompactedEvent.new(**args)
            when :"session.error"
              Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent.new(**args)
            when :"session.status_rescheduled"
              Anthropic::Beta::Sessions::BetaManagedAgentsSessionStatusRescheduledEvent.new(**args)
            when :"session.status_running"
              Anthropic::Beta::Sessions::BetaManagedAgentsSessionStatusRunningEvent.new(**args)
            when :"session.status_idle"
              Anthropic::Beta::Sessions::BetaManagedAgentsSessionStatusIdleEvent.new(**args)
            when :"session.status_terminated"
              Anthropic::Beta::Sessions::BetaManagedAgentsSessionStatusTerminatedEvent.new(**args)
            when :"session.thread_created"
              Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadCreatedEvent.new(**args)
            when :"span.outcome_evaluation_start"
              Anthropic::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationStartEvent.new(**args)
            when :"span.outcome_evaluation_end"
              Anthropic::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationEndEvent.new(**args)
            when :"span.model_request_start"
              Anthropic::Beta::Sessions::BetaManagedAgentsSpanModelRequestStartEvent.new(**args)
            when :"span.model_request_end"
              Anthropic::Beta::Sessions::BetaManagedAgentsSpanModelRequestEndEvent.new(**args)
            when :"span.outcome_evaluation_ongoing"
              Anthropic::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent.new(**args)
            when :"user.define_outcome"
              Anthropic::Beta::Sessions::BetaManagedAgentsUserDefineOutcomeEvent.new(**args)
            when :"session.deleted"
              Anthropic::Beta::Sessions::BetaManagedAgentsSessionDeletedEvent.new(**args)
            when :"session.thread_status_running"
              Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRunningEvent.new(**args)
            when :"session.thread_status_idle"
              Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusIdleEvent.new(**args)
            when :"session.thread_status_terminated"
              Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusTerminatedEvent.new(**args)
            when :"user.tool_result"
              Anthropic::Beta::BetaManagedAgentsUserToolResultEvent.new(**args)
            when :"session.thread_status_rescheduled"
              Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRescheduledEvent.new(**args)
            when :"session.updated"
              Anthropic::Beta::BetaManagedAgentsSessionUpdatedEvent.new(**args)
            when :event_start
              Anthropic::Beta::BetaManagedAgentsStartEvent.new(**args)
            when :event_delta
              Anthropic::Beta::BetaManagedAgentsDeltaEvent.new(**args)
            when :"system.message"
              Anthropic::Beta::BetaManagedAgentsSystemMessageEvent.new(**args)
            when :"session.usage"
              Anthropic::Beta::BetaManagedAgentsSessionUsageEvent.new(**args)
            when :"agent.mcp_skill_read"
              Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadEvent.new(**args)
            when :"agent.mcp_skill_read_result"
              Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadResultEvent.new(**args)
            when :"user.mcp_skill_confirmation"
              Anthropic::Beta::Sessions::BetaManagedAgentsUserMCPSkillConfirmationEvent.new(**args)
            when :"workflow_run.created"
              Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunCreatedEvent.new(**args)
            when :"workflow_run.status_ended"
              Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusEndedEvent.new(**args)
            when :"workflow_run.phase_started"
              Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunPhaseStartedEvent.new(**args)
            when :"workflow_run.phase_ended"
              Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunPhaseEndedEvent.new(**args)
            when :"workflow_run.status_running"
              Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusRunningEvent.new(**args)
            when :"workflow_run.status_idle"
              Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusIdleEvent.new(**args)
            when :"workflow_run.error"
              Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunErrorEvent.new(**args)
            else
              raise ArgumentError, "unknown type: #{type}"
            end
          end
        end
      end
    end
  end
end
