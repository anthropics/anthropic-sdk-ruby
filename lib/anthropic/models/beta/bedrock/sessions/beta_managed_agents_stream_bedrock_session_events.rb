# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          # Server-sent event in the session stream.
          #
          # @see Anthropic::Resources::Beta::Bedrock::BedrockSessions::BedrockEvents#stream_events
          module BetaManagedAgentsStreamBedrockSessionEvents
            extend Anthropic::Internal::Type::Union

            discriminator :type

            # A user message event in the session conversation.
            variant :"user.message",
                    -> { Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent }

            # An interrupt event that pauses agent execution and returns control to the user.
            variant :"user.interrupt",
                    -> { Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserInterruptEvent }

            # A tool confirmation event that approves or denies a pending tool execution.
            variant :"user.tool_confirmation",
                    -> {
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent
                    }

            # Event sent by the client providing the result of a custom tool execution.
            variant :"user.custom_tool_result",
                    -> {
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent
                    }

            # A stored `user.define_outcome` event. It holds the server-generated `outcome_id` that the `span.outcome_evaluation_*` events reference. Amazon Bedrock does not support outcomes: a request that sends this event fails with a 400 error. When the error has details, `error.details.error_code` is `feature_unsupported_on_platform`.
            variant :"user.define_outcome",
                    -> { Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserDefineOutcomeEvent }

            # Event sent by the client providing the result of an agent-toolset tool execution. Only valid on `self_hosted` environments, where sandbox-routed tools are executed by the client rather than the server.
            variant :"user.tool_result", -> { Anthropic::Beta::BetaManagedAgentsUserToolResultEvent }

            # A mid-conversation system message event. Carries system-role content that is appended to the session as a `role: "system"` turn.
            variant :"system.message",
                    -> { Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSystemMessageEvent }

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
                    -> { Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentMCPToolResultEvent }

            # Event emitted when the agent invokes a built-in agent tool.
            variant :"agent.tool_use", -> { Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolUseEvent }

            # The result of a tool call that the service ran or ended itself, such as a memory tool call, or a built-in tool call that was interrupted or denied. A call that goes to the sandbox normally gets a `user.tool_result` event instead, even when the sandbox does not start or stops answering. Clients cannot send either event.
            variant :"agent.tool_result",
                    -> { Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentToolResultEvent }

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
            variant :"session.error",
                    -> { Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent }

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

            # A session thread has begun executing. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.
            variant :"session.thread_status_running",
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRunningEvent }

            # A session thread has yielded and is awaiting input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.
            variant :"session.thread_status_idle",
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusIdleEvent }

            # A session thread has terminated and will accept no further input. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.
            variant :"session.thread_status_terminated",
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusTerminatedEvent }

            # A session thread hit a transient error and is retrying automatically. Emitted on the thread's own stream and cross-posted to the primary stream for child threads.
            variant :"session.thread_status_rescheduled",
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRescheduledEvent }

            # Emitted when a session update changed at least one field. The new configuration applies from the next turn.
            variant :"session.updated",
                    -> { Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionUpdatedEvent }

            # Emitted when a session has been deleted. Terminates any active event stream — no further events will be emitted for this session.
            variant :"session.deleted", -> { Anthropic::Beta::Sessions::BetaManagedAgentsSessionDeletedEvent }

            # Periodic snapshot of the session's cumulative usage and tracked list cost.
            variant :"session.usage", -> { Anthropic::Beta::BetaManagedAgentsSessionUsageEvent }

            # An MCP server needs a person to act before it can finish a tool call, for example to sign in or give consent at a link. MCP calls this an elicitation. The person is the one who signed in through an identity provider and created the session: the `person_actor` in the session's `created_by`. The service sends this event only on a session that a person created and whose agent names a gateway that takes the person's token. On any other session, for example one whose `created_by` is a `role_actor`, a tool call whose MCP server asks ends with an error result.
            #
            # Show the request to the person, then send a `user.mcp_elicitation_response` event. Until then, or until a `user.interrupt` reaches the thread, the call waits. Such an interrupt ends the tool call with an error result, and the service applies no answer after it. The wait has no default answer and no time limit, but you can answer only while the session accepts events: a terminated or archived session accepts none. If the person needs a new link, send `accept`. A new link comes only if the MCP server asks again.
            #
            # Act on this event when it arrives. Do not wait for `session.status_idle`, which comes only when every thread is idle. The `session.thread_status_idle` event of the waiting thread has `stop_reason.type` `requires_action`, and its `stop_reason.event_ids` holds this event's id.
            variant :"agent.mcp_elicitation",
                    -> {
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentMCPElicitationEvent
                    }

            # An answer to an `agent.mcp_elicitation`, as the service returns it. The event list holds only the answer that the service applied. The response to your send-events request holds this event for every answer, even for an answer that the service did not apply.
            variant :"user.mcp_elicitation_response",
                    -> {
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEvent
                    }

            # Emitted when a model request is initiated by the agent.
            variant :"span.model_request_start",
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsSpanModelRequestStartEvent }

            # Emitted when a model request completes.
            variant :"span.model_request_end",
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsSpanModelRequestEndEvent }

            # Emitted when an outcome evaluation cycle begins.
            variant :"span.outcome_evaluation_start",
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationStartEvent }

            # Periodic heartbeat emitted while an outcome evaluation cycle is in progress. Distinguishes 'evaluation is actively running' from 'evaluation is stuck' between the corresponding `span.outcome_evaluation_start` and `span.outcome_evaluation_end` events.
            variant :"span.outcome_evaluation_ongoing",
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent }

            # Emitted when an outcome evaluation cycle completes. Carries the verdict and aggregate token usage. A verdict of `needs_revision` means another evaluation cycle follows; `satisfied`, `max_iterations_reached`, `failed`, or `interrupted` are terminal — no further evaluation cycles follow.
            variant :"span.outcome_evaluation_end",
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationEndEvent }

            # Opens a preview of a buffered event. Carries the previewed event's type and id only. Followed by zero or more event_delta events with the same event id, normally concluded by the buffered event carrying that id. If the producing model request ends without that event (an error or interrupt mid-stream), its terminal span.model_request_end closes the preview. Only sent on stream connections that opt in via event_deltas; never appears in event history.
            variant :event_start, -> { Anthropic::Beta::BetaManagedAgentsStartEvent }

            # An incremental update to an event that is still being streamed. Deltas are best-effort and may stop early; when the buffered event with id == event_id is produced it carries the complete content. A model request that ends early (an error or interrupt) produces no buffered event — its terminal span.model_request_end closes the preview. Only sent on stream connections that opt in via event_deltas; never appears in event history.
            variant :event_delta, -> { Anthropic::Beta::BetaManagedAgentsDeltaEvent }

            module Type
              extend Anthropic::Internal::Type::Enum

              USER_MESSAGE = :"user.message"
              USER_INTERRUPT = :"user.interrupt"
              USER_TOOL_CONFIRMATION = :"user.tool_confirmation"
              USER_CUSTOM_TOOL_RESULT = :"user.custom_tool_result"
              USER_DEFINE_OUTCOME = :"user.define_outcome"
              USER_TOOL_RESULT = :"user.tool_result"
              SYSTEM_MESSAGE = :"system.message"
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
              SESSION_THREAD_STATUS_RUNNING = :"session.thread_status_running"
              SESSION_THREAD_STATUS_IDLE = :"session.thread_status_idle"
              SESSION_THREAD_STATUS_TERMINATED = :"session.thread_status_terminated"
              SESSION_THREAD_STATUS_RESCHEDULED = :"session.thread_status_rescheduled"
              SESSION_UPDATED = :"session.updated"
              SESSION_DELETED = :"session.deleted"
              SESSION_USAGE = :"session.usage"
              AGENT_MCP_ELICITATION = :"agent.mcp_elicitation"
              USER_MCP_ELICITATION_RESPONSE = :"user.mcp_elicitation_response"
              SPAN_MODEL_REQUEST_START = :"span.model_request_start"
              SPAN_MODEL_REQUEST_END = :"span.model_request_end"
              SPAN_OUTCOME_EVALUATION_START = :"span.outcome_evaluation_start"
              SPAN_OUTCOME_EVALUATION_ONGOING = :"span.outcome_evaluation_ongoing"
              SPAN_OUTCOME_EVALUATION_END = :"span.outcome_evaluation_end"
              EVENT_START = :event_start
              EVENT_DELTA = :event_delta

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @!method self.variants
            #   @return [Array(Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserInterruptEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserDefineOutcomeEvent, Anthropic::Models::Beta::BetaManagedAgentsUserToolResultEvent, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSystemMessageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentCustomToolUseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMessageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThinkingEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMCPToolUseEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentMCPToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolUseEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadMessageReceivedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadMessageSentEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadContextCompactedEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusRescheduledEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusTerminatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadCreatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusTerminatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRescheduledEvent, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionUpdatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionDeletedEvent, Anthropic::Models::Beta::BetaManagedAgentsSessionUsageEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentMCPElicitationEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelRequestStartEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelRequestEndEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationStartEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationEndEvent, Anthropic::Models::Beta::BetaManagedAgentsStartEvent, Anthropic::Models::Beta::BetaManagedAgentsDeltaEvent)]

            # Creates a new instance of the variant class whose `type` matches the given
            # value, passing the remaining arguments to its constructor.
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionEvents}
            # for more details.
            #
            # @param type [Symbol, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsStreamBedrockSessionEvents::Type, String]
            #
            # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
            #
            #   @option args [String] :id Unique identifier for this event.
            #
            #   @option args [Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsImageBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsDocumentBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRedactedBlock>, Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsImageBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsDocumentBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSearchResultBlock>, Array<Anthropic::Models::Beta::BetaManagedAgentsSystemContentBlock>, Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRedactedBlock>] :content Array of content blocks comprising the user message.
            #
            #   @option args [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil] :sent_by The caller that sent this event. Null when no sender was recorded.
            #
            #   @option args [Time, Time, nil] :processed_at Timestamp when the agent finished processing this message.
            #
            #   @option args [String, String, nil] :session_thread_id If absent, interrupts every non-archived thread in a multiagent session (or the…
            #
            #   @option args [Symbol, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent::Result, String] :result The confirmation result: 'allow' or 'deny'.
            #
            #   @option args [String] :tool_use_id The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use`…
            #
            #   @option args [String] :deny_message Message providing context for a 'deny' decision.
            #
            #   @option args [String] :custom_tool_use_id The id of the `agent.custom_tool_use` event this result corresponds to.
            #
            #   @option args [Boolean, Boolean, nil] :is_error Whether the tool execution resulted in an error.
            #
            #   @option args [String] :description What the agent should produce. Copied from the input event.
            #
            #   @option args [Integer, nil] :max_iterations Evaluate-then-revise cycles before giving up.
            #
            #   @option args [String] :outcome_id Server-generated `outc_` ID for this outcome.
            #
            #   @option args [Anthropic::Models::Beta::Sessions::BetaManagedAgentsFileRubric, Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextRubric] :rubric How to grade the outcome.
            #
            #   @option args [Hash{Symbol=>Object}] :input Input parameters for the tool call.
            #
            #   @option args [String] :name Name of the custom tool being called.
            #
            #   @option args [Symbol, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentEvaluatedPermission] :evaluated_permission The server's permission decision for this call.
            #
            #   @option args [Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAllow, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAlwaysAsk, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAuto, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationPreviouslyConfirmed, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolEvaluationAskOnce] :evaluation Which resolved permission_policy produced evaluated_permission: always_allow…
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
            #   @option args [Anthropic::Models::Beta::Sessions::BetaManagedAgentsUnknownErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelOverloadedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelRateLimitedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsModelRequestFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPConnectionFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMCPAuthenticationFailedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsToolUseLimitReachedErrorObject, Anthropic::Models::Beta::Sessions::BetaManagedAgentsCompactionLimitReachedErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsS3AccessDeniedErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsS3NotFoundErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsS3MountErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsS3CopyErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsMountPathConflictErrorObject, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsWorkingDirectoryErrorObject] :error
            #
            #   @option args [Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionRefusalStopDetails, nil] :stop_details Structured information about why the session stopped.
            #
            #   @option args [Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionEndTurn, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionRequiresAction, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionRetriesExhausted, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionBudgetReached, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionRefusal] :stop_reason
            #
            #   @option args [String] :agent_name Name of the callable agent the thread runs.
            #
            #   @option args [String, nil] :workflow_run_id Identifier of the workflow run that created the thread, or `null` for any other…
            #
            #   @option args [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgent] :agent The session's effective agent configuration after the update.
            #
            #   @option args [Anthropic::Models::Beta::BetaManagedAgentsBudgetLimit, nil] :budget The session's budget after the update: the new budget when set or replaced, or…
            #
            #   @option args [Hash{Symbol=>String}] :metadata The session's full metadata after the update, when this field has entries.
            #
            #   @option args [String] :title The session's new title. Present only when the update changed it.
            #
            #   @option args [Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionUsageSnapshot, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelUsage] :usage The session's cumulative usage at the snapshot time.
            #
            #   @option args [Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationURLRequest] :request What the MCP server asks the person to do.
            #
            #   @option args [String] :mcp_elicitation_id The id of the `agent.mcp_elicitation` event that this answers.
            #
            #   @option args [Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationAccept, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationDecline, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationCancel] :response The answer.
            #
            #   @option args [String] :model_request_start_id The id of the corresponding `span.model_request_start` event.
            #
            #   @option args [Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelUsage] :model_usage Token usage for this model request.
            #
            #   @option args [Integer] :iteration 0-indexed revision cycle.
            #
            #   @option args [String] :explanation Human-readable explanation of the verdict.
            #
            #   @option args [String] :outcome_evaluation_start_id The id of the corresponding `span.outcome_evaluation_start` event.
            #
            #   @option args [Anthropic::Models::Beta::BetaManagedAgentsAgentMessagePreview, Anthropic::Models::Beta::BetaManagedAgentsAgentThinkingPreview] :event The previewed event's type and id.
            #
            #   @option args [Anthropic::Models::Beta::BetaManagedAgentsDeltaContent] :delta One fragment of the previewed event.
            #
            #   @option args [String] :event_id The id of the event being previewed.
            #
            # @raise [ArgumentError]
            # @return [Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserInterruptEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserDefineOutcomeEvent, Anthropic::Models::Beta::BetaManagedAgentsUserToolResultEvent, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSystemMessageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentCustomToolUseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMessageEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThinkingEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentMCPToolUseEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentMCPToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentToolUseEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentToolResultEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadMessageReceivedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadMessageSentEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsAgentThreadContextCompactedEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusRescheduledEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionStatusTerminatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadCreatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRunningEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusIdleEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusTerminatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRescheduledEvent, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionUpdatedEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionDeletedEvent, Anthropic::Models::Beta::BetaManagedAgentsSessionUsageEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentMCPElicitationEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelRequestStartEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanModelRequestEndEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationStartEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationEndEvent, Anthropic::Models::Beta::BetaManagedAgentsStartEvent, Anthropic::Models::Beta::BetaManagedAgentsDeltaEvent]
            def self.new(type:, **args)
              case type.to_sym
              when :"user.message"
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent.new(**args)
              when :"user.interrupt"
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserInterruptEvent.new(**args)
              when :"user.tool_confirmation"
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent.new(
                  **args
                )
              when :"user.custom_tool_result"
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent.new(
                  **args
                )
              when :"user.define_outcome"
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserDefineOutcomeEvent.new(**args)
              when :"user.tool_result"
                Anthropic::Beta::BetaManagedAgentsUserToolResultEvent.new(**args)
              when :"system.message"
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSystemMessageEvent.new(**args)
              when :"agent.custom_tool_use"
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentCustomToolUseEvent.new(**args)
              when :"agent.message"
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentMessageEvent.new(**args)
              when :"agent.thinking"
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentThinkingEvent.new(**args)
              when :"agent.mcp_tool_use"
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPToolUseEvent.new(**args)
              when :"agent.mcp_tool_result"
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentMCPToolResultEvent.new(
                  **args
                )
              when :"agent.tool_use"
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolUseEvent.new(**args)
              when :"agent.tool_result"
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentToolResultEvent.new(**args)
              when :"agent.thread_message_received"
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentThreadMessageReceivedEvent.new(**args)
              when :"agent.thread_message_sent"
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentThreadMessageSentEvent.new(**args)
              when :"agent.thread_context_compacted"
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentThreadContextCompactedEvent.new(**args)
              when :"session.error"
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionErrorEvent.new(**args)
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
              when :"session.thread_status_running"
                Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRunningEvent.new(**args)
              when :"session.thread_status_idle"
                Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusIdleEvent.new(**args)
              when :"session.thread_status_terminated"
                Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusTerminatedEvent.new(**args)
              when :"session.thread_status_rescheduled"
                Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRescheduledEvent.new(**args)
              when :"session.updated"
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionUpdatedEvent.new(**args)
              when :"session.deleted"
                Anthropic::Beta::Sessions::BetaManagedAgentsSessionDeletedEvent.new(**args)
              when :"session.usage"
                Anthropic::Beta::BetaManagedAgentsSessionUsageEvent.new(**args)
              when :"agent.mcp_elicitation"
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentMCPElicitationEvent.new(
                  **args
                )
              when :"user.mcp_elicitation_response"
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEvent.new(
                  **args
                )
              when :"span.model_request_start"
                Anthropic::Beta::Sessions::BetaManagedAgentsSpanModelRequestStartEvent.new(**args)
              when :"span.model_request_end"
                Anthropic::Beta::Sessions::BetaManagedAgentsSpanModelRequestEndEvent.new(**args)
              when :"span.outcome_evaluation_start"
                Anthropic::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationStartEvent.new(**args)
              when :"span.outcome_evaluation_ongoing"
                Anthropic::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent.new(**args)
              when :"span.outcome_evaluation_end"
                Anthropic::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationEndEvent.new(**args)
              when :event_start
                Anthropic::Beta::BetaManagedAgentsStartEvent.new(**args)
              when :event_delta
                Anthropic::Beta::BetaManagedAgentsDeltaEvent.new(**args)
              else
                raise ArgumentError, "unknown type: #{type}"
              end
            end
          end
        end
      end
    end
  end
end
