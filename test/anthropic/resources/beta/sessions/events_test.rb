# frozen_string_literal: true

require_relative "../../../test_helper"

class Anthropic::Test::Resources::Beta::Sessions::EventsTest < Anthropic::Test::ResourceTest
  def test_list
    response =
      @anthropic.beta.sessions.events.list(
        "sesn_011CZkZAtmR3yMPDzynEDxu7",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::Sessions::BetaManagedAgentsSessionEvent
    end

    assert_pattern do
      case row
      in Anthropic::Beta::Sessions::BetaManagedAgentsUserMessageEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsUserInterruptEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsAgentCustomToolUseEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsAgentMessageEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsAgentThinkingEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPToolUseEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPToolResultEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolUseEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolResultEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsAgentThreadMessageReceivedEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsAgentThreadMessageSentEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsAgentThreadContextCompactedEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsSessionStatusRescheduledEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsSessionStatusRunningEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsSessionStatusIdleEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsSessionStatusTerminatedEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadCreatedEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationStartEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationEndEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsSpanModelRequestStartEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsSpanModelRequestEndEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsSpanOutcomeEvaluationOngoingEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsUserDefineOutcomeEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsSessionDeletedEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRunningEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusIdleEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusTerminatedEvent
      in Anthropic::Beta::BetaManagedAgentsUserToolResultEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusRescheduledEvent
      in Anthropic::Beta::BetaManagedAgentsSessionUpdatedEvent
      in Anthropic::Beta::BetaManagedAgentsSystemMessageEvent
      in Anthropic::Beta::BetaManagedAgentsSessionUsageEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadResultEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsUserMCPSkillConfirmationEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunCreatedEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusEndedEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunPhaseStartedEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunPhaseEndedEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusRunningEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunStatusIdleEvent
      in Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunErrorEvent
      end
    end

    assert_pattern do
      case row
      in {
        type: :"user.message",
        id: String,
        content: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::Sessions::BetaManagedAgentsUserMessageEvent::Content
        ]),
        processed_at: Time | nil
      }
      in {type: :"user.interrupt", id: String, processed_at: Time | nil, session_thread_id: String | nil}
      in {
        type: :"user.tool_confirmation",
        id: String,
        result: Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent::Result,
        tool_use_id: String,
        deny_message: String | nil,
        processed_at: Time | nil,
        session_thread_id: String | nil
      }
      in {
        type: :"user.custom_tool_result",
        id: String,
        custom_tool_use_id: String,
        content: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEvent::Content
        ]) | nil,
        is_error: Anthropic::Internal::Type::Boolean | nil,
        processed_at: Time | nil,
        session_thread_id: String | nil
      }
      in {
        type: :"agent.custom_tool_use",
        id: String,
        input: ^(Anthropic::Internal::Type::HashOf[Anthropic::Internal::Type::Unknown]),
        name: String,
        processed_at: Time,
        evaluated_permission: Anthropic::Beta::Sessions::BetaManagedAgentsAgentEvaluatedPermission | nil,
        evaluation: Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluation | nil,
        session_thread_id: String | nil
      }
      in {
        type: :"agent.message",
        id: String,
        content: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::Sessions::BetaManagedAgentsAgentMessageEvent::Content
        ]),
        processed_at: Time
      }
      in {type: :"agent.thinking", id: String, processed_at: Time}
      in {
        type: :"agent.mcp_tool_use",
        id: String,
        input: ^(Anthropic::Internal::Type::HashOf[Anthropic::Internal::Type::Unknown]),
        mcp_server_name: String,
        name: String,
        processed_at: Time,
        evaluated_permission: Anthropic::Beta::Sessions::BetaManagedAgentsAgentEvaluatedPermission | nil,
        evaluation: Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluation | nil,
        session_thread_id: String | nil
      }
      in {
        type: :"agent.mcp_tool_result",
        id: String,
        mcp_tool_use_id: String,
        processed_at: Time,
        content: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPToolResultEvent::Content
        ]) | nil,
        is_error: Anthropic::Internal::Type::Boolean | nil
      }
      in {
        type: :"agent.tool_use",
        id: String,
        input: ^(Anthropic::Internal::Type::HashOf[Anthropic::Internal::Type::Unknown]),
        name: String,
        processed_at: Time,
        evaluated_permission: Anthropic::Beta::Sessions::BetaManagedAgentsAgentEvaluatedPermission | nil,
        evaluation: Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluation | nil,
        session_thread_id: String | nil
      }
      in {
        type: :"agent.tool_result",
        id: String,
        processed_at: Time,
        tool_use_id: String,
        content: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolResultEvent::Content
        ]) | nil,
        is_error: Anthropic::Internal::Type::Boolean | nil
      }
      in {
        type: :"agent.thread_message_received",
        id: String,
        content: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::Sessions::BetaManagedAgentsAgentThreadMessageReceivedEvent::Content
        ]),
        from_session_thread_id: String,
        processed_at: Time,
        from_agent_name: String | nil
      }
      in {
        type: :"agent.thread_message_sent",
        id: String,
        content: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::Sessions::BetaManagedAgentsAgentThreadMessageSentEvent::Content
        ]),
        processed_at: Time,
        to_session_thread_id: String,
        to_agent_name: String | nil
      }
      in {type: :"agent.thread_context_compacted", id: String, processed_at: Time}
      in {
        type: :"session.error",
        id: String,
        error: Anthropic::Beta::Sessions::BetaManagedAgentsSessionErrorEvent::Error,
        processed_at: Time
      }
      in {type: :"session.status_rescheduled", id: String, processed_at: Time}
      in {type: :"session.status_running", id: String, processed_at: Time}
      in {
        type: :"session.status_idle",
        id: String,
        processed_at: Time,
        stop_details: Anthropic::Beta::Sessions::BetaManagedAgentsSessionRefusalStopDetails | nil,
        stop_reason: Anthropic::Beta::Sessions::BetaManagedAgentsSessionStatusIdleEvent::StopReason
      }
      in {type: :"session.status_terminated", id: String, processed_at: Time}
      in {
        type: :"session.thread_created",
        id: String,
        agent_name: String,
        processed_at: Time,
        session_thread_id: String,
        workflow_run_id: String | nil
      }
      in {
        type: :"span.outcome_evaluation_start",
        id: String,
        iteration: Integer,
        outcome_id: String,
        processed_at: Time
      }
      in {
        type: :"span.outcome_evaluation_end",
        id: String,
        explanation: String,
        iteration: Integer,
        outcome_evaluation_start_id: String,
        outcome_id: String,
        processed_at: Time,
        result: String,
        usage: Anthropic::Beta::Sessions::BetaManagedAgentsSpanModelUsage
      }
      in {type: :"span.model_request_start", id: String, processed_at: Time}
      in {
        type: :"span.model_request_end",
        id: String,
        is_error: Anthropic::Internal::Type::Boolean | nil,
        model_request_start_id: String,
        model_usage: Anthropic::Beta::Sessions::BetaManagedAgentsSpanModelUsage,
        processed_at: Time
      }
      in {
        type: :"span.outcome_evaluation_ongoing",
        id: String,
        iteration: Integer,
        outcome_id: String,
        processed_at: Time
      }
      in {
        type: :"user.define_outcome",
        id: String,
        description: String,
        max_iterations: Integer | nil,
        outcome_id: String,
        processed_at: Time,
        rubric: Anthropic::Beta::Sessions::BetaManagedAgentsUserDefineOutcomeEvent::Rubric
      }
      in {type: :"session.deleted", id: String, processed_at: Time}
      in {
        type: :"session.thread_status_running",
        id: String,
        agent_name: String,
        processed_at: Time,
        session_thread_id: String
      }
      in {
        type: :"session.thread_status_idle",
        id: String,
        agent_name: String,
        processed_at: Time,
        session_thread_id: String,
        stop_details: Anthropic::Beta::Sessions::BetaManagedAgentsSessionRefusalStopDetails | nil,
        stop_reason: Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatusIdleEvent::StopReason
      }
      in {
        type: :"session.thread_status_terminated",
        id: String,
        agent_name: String,
        processed_at: Time,
        session_thread_id: String
      }
      in {
        type: :"user.tool_result",
        id: String,
        tool_use_id: String,
        content: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::BetaManagedAgentsUserToolResultEvent::Content
        ]) | nil,
        is_error: Anthropic::Internal::Type::Boolean | nil,
        processed_at: Time | nil,
        session_thread_id: String | nil
      }
      in {
        type: :"session.thread_status_rescheduled",
        id: String,
        agent_name: String,
        processed_at: Time,
        session_thread_id: String
      }
      in {
        type: :"session.updated",
        id: String,
        processed_at: Time,
        agent: Anthropic::Beta::BetaManagedAgentsSessionAgent | nil,
        budget: Anthropic::Beta::BetaManagedAgentsBudgetLimit | nil,
        metadata: ^(Anthropic::Internal::Type::HashOf[String]) | nil,
        title: String | nil
      }
      in {
        type: :"system.message",
        id: String,
        content: ^(Anthropic::Internal::Type::ArrayOf[Anthropic::Beta::BetaManagedAgentsSystemContentBlock]),
        processed_at: Time | nil
      }
      in {
        type: :"session.usage",
        id: String,
        processed_at: Time,
        usage: Anthropic::Beta::Sessions::BetaManagedAgentsSessionUsageSnapshot,
        budget: Anthropic::Beta::BetaManagedAgentsBudgetLimit | nil
      }
      in {
        type: :"agent.mcp_skill_read",
        id: String,
        evaluated_permission: Anthropic::Beta::Sessions::BetaManagedAgentsAgentEvaluatedPermission,
        evaluation: Anthropic::Beta::Sessions::BetaManagedAgentsAgentToolEvaluation | nil,
        mcp_server_name: String,
        path: String,
        processed_at: Time,
        session_thread_id: String | nil,
        skill_description: String | nil,
        skill_name: String | nil,
        skill_uri: String,
        skill_version: String | nil
      }
      in {
        type: :"agent.mcp_skill_read_result",
        id: String,
        content: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadResultEvent::Content
        ]),
        is_error: Anthropic::Internal::Type::Boolean,
        mcp_skill_read_id: String,
        processed_at: Time
      }
      in {
        type: :"user.mcp_skill_confirmation",
        id: String,
        decision: Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecision,
        mcp_skill_read_id: String,
        processed_at: Time | nil,
        session_thread_id: String | nil
      }
      in {
        type: :"workflow_run.created",
        id: String,
        description: String | nil,
        name: String,
        phases: ^(Anthropic::Internal::Type::ArrayOf[
          Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunPhase
        ]),
        processed_at: Time,
        workflow_run_id: String
      }
      in {
        type: :"workflow_run.status_ended",
        id: String,
        processed_at: Time,
        result: Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunResult,
        workflow_run_id: String
      }
      in {
        type: :"workflow_run.phase_started",
        id: String,
        processed_at: Time,
        workflow_run_id: String,
        workflow_run_phase_id: String
      }
      in {
        type: :"workflow_run.phase_ended",
        id: String,
        phase_started_id: String,
        processed_at: Time,
        workflow_run_id: String,
        workflow_run_phase_id: String
      }
      in {type: :"workflow_run.status_running", id: String, processed_at: Time, workflow_run_id: String}
      in {type: :"workflow_run.status_idle", id: String, processed_at: Time, workflow_run_id: String}
      in {
        type: :"workflow_run.error",
        id: String,
        error: Anthropic::Beta::Sessions::BetaManagedAgentsWorkflowRunErrorObject,
        processed_at: Time,
        workflow_run_id: String | nil
      }
      end
    end
  end

  def test_send__required_params
    response =
      @anthropic.beta.sessions.events.send_(
        "sesn_011CZkZAtmR3yMPDzynEDxu7",
        events: [{content: [{text: "Where is my order #1234?", type: :text}], type: :"user.message"}],
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Sessions::BetaManagedAgentsSendSessionEvents
    end

    assert_pattern do
      response => {
        data: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::Sessions::BetaManagedAgentsSendSessionEvents::Data
        ]) | nil
      }
    end
  end
end
