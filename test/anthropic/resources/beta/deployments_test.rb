# frozen_string_literal: true

require_relative "../../test_helper"

class Anthropic::Test::Resources::Beta::DeploymentsTest < Anthropic::Test::ResourceTest
  def test_create_required_params
    response =
      @anthropic.beta.deployments.create(
        agent: {id: "agent_011CZkYpogX7uDKUyvBTophP", type: :agent},
        environment_id: "env_011CZkZ9X2dpNyB7HsEFoRfW",
        initial_events: [
          {
            content: [{text: "Compile yesterday's orders into report.md.", type: :text}],
            type: :"user.message"
          }
        ],
        name: "Daily order report",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaManagedAgentsDeployment
    end

    assert_pattern do
      response => {
        id: String,
        agent: Anthropic::Beta::BetaManagedAgentsAgentReference,
        archived_at: Time | nil,
        async_tools: Anthropic::Beta::BetaManagedAgentsSessionAsyncTools,
        created_at: Time,
        description: String | nil,
        environment_id: String,
        initial_events: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::BetaManagedAgentsDeploymentInitialEvent
        ]),
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        name: String,
        paused_reason: Anthropic::Beta::BetaManagedAgentsDeploymentPausedReason | nil,
        resources: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::BetaManagedAgentsSessionResourceConfig
        ]),
        schedule: Anthropic::Beta::BetaManagedAgentsSchedule | nil,
        status: Anthropic::Beta::BetaManagedAgentsDeploymentStatus,
        type: Symbol,
        updated_at: Time,
        vault_ids: ^(Anthropic::Internal::Type::ArrayOf[String]),
        budget: Anthropic::Beta::BetaManagedAgentsBudgetLimit | nil
      }
    end
  end

  def test_retrieve
    response =
      @anthropic.beta.deployments.retrieve(
        "depl_011CZkZcDH3vPqd7xnEfwTai",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaManagedAgentsDeployment
    end

    assert_pattern do
      response => {
        id: String,
        agent: Anthropic::Beta::BetaManagedAgentsAgentReference,
        archived_at: Time | nil,
        async_tools: Anthropic::Beta::BetaManagedAgentsSessionAsyncTools,
        created_at: Time,
        description: String | nil,
        environment_id: String,
        initial_events: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::BetaManagedAgentsDeploymentInitialEvent
        ]),
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        name: String,
        paused_reason: Anthropic::Beta::BetaManagedAgentsDeploymentPausedReason | nil,
        resources: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::BetaManagedAgentsSessionResourceConfig
        ]),
        schedule: Anthropic::Beta::BetaManagedAgentsSchedule | nil,
        status: Anthropic::Beta::BetaManagedAgentsDeploymentStatus,
        type: Symbol,
        updated_at: Time,
        vault_ids: ^(Anthropic::Internal::Type::ArrayOf[String]),
        budget: Anthropic::Beta::BetaManagedAgentsBudgetLimit | nil
      }
    end
  end

  def test_update
    response =
      @anthropic.beta.deployments.update(
        "depl_011CZkZcDH3vPqd7xnEfwTai",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaManagedAgentsDeployment
    end

    assert_pattern do
      response => {
        id: String,
        agent: Anthropic::Beta::BetaManagedAgentsAgentReference,
        archived_at: Time | nil,
        async_tools: Anthropic::Beta::BetaManagedAgentsSessionAsyncTools,
        created_at: Time,
        description: String | nil,
        environment_id: String,
        initial_events: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::BetaManagedAgentsDeploymentInitialEvent
        ]),
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        name: String,
        paused_reason: Anthropic::Beta::BetaManagedAgentsDeploymentPausedReason | nil,
        resources: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::BetaManagedAgentsSessionResourceConfig
        ]),
        schedule: Anthropic::Beta::BetaManagedAgentsSchedule | nil,
        status: Anthropic::Beta::BetaManagedAgentsDeploymentStatus,
        type: Symbol,
        updated_at: Time,
        vault_ids: ^(Anthropic::Internal::Type::ArrayOf[String]),
        budget: Anthropic::Beta::BetaManagedAgentsBudgetLimit | nil
      }
    end
  end

  def test_list
    response = @anthropic.beta.deployments.list(request_options: {extra_query: {beta: "true"}})

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::BetaManagedAgentsDeployment
    end

    assert_pattern do
      row => {
        id: String,
        agent: Anthropic::Beta::BetaManagedAgentsAgentReference,
        archived_at: Time | nil,
        async_tools: Anthropic::Beta::BetaManagedAgentsSessionAsyncTools,
        created_at: Time,
        description: String | nil,
        environment_id: String,
        initial_events: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::BetaManagedAgentsDeploymentInitialEvent
        ]),
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        name: String,
        paused_reason: Anthropic::Beta::BetaManagedAgentsDeploymentPausedReason | nil,
        resources: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::BetaManagedAgentsSessionResourceConfig
        ]),
        schedule: Anthropic::Beta::BetaManagedAgentsSchedule | nil,
        status: Anthropic::Beta::BetaManagedAgentsDeploymentStatus,
        type: Symbol,
        updated_at: Time,
        vault_ids: ^(Anthropic::Internal::Type::ArrayOf[String]),
        budget: Anthropic::Beta::BetaManagedAgentsBudgetLimit | nil
      }
    end
  end

  def test_archive
    response =
      @anthropic.beta.deployments.archive(
        "depl_011CZkZcDH3vPqd7xnEfwTai",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaManagedAgentsDeployment
    end

    assert_pattern do
      response => {
        id: String,
        agent: Anthropic::Beta::BetaManagedAgentsAgentReference,
        archived_at: Time | nil,
        async_tools: Anthropic::Beta::BetaManagedAgentsSessionAsyncTools,
        created_at: Time,
        description: String | nil,
        environment_id: String,
        initial_events: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::BetaManagedAgentsDeploymentInitialEvent
        ]),
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        name: String,
        paused_reason: Anthropic::Beta::BetaManagedAgentsDeploymentPausedReason | nil,
        resources: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::BetaManagedAgentsSessionResourceConfig
        ]),
        schedule: Anthropic::Beta::BetaManagedAgentsSchedule | nil,
        status: Anthropic::Beta::BetaManagedAgentsDeploymentStatus,
        type: Symbol,
        updated_at: Time,
        vault_ids: ^(Anthropic::Internal::Type::ArrayOf[String]),
        budget: Anthropic::Beta::BetaManagedAgentsBudgetLimit | nil
      }
    end
  end

  def test_pause
    response =
      @anthropic.beta.deployments.pause(
        "depl_011CZkZcDH3vPqd7xnEfwTai",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaManagedAgentsDeployment
    end

    assert_pattern do
      response => {
        id: String,
        agent: Anthropic::Beta::BetaManagedAgentsAgentReference,
        archived_at: Time | nil,
        async_tools: Anthropic::Beta::BetaManagedAgentsSessionAsyncTools,
        created_at: Time,
        description: String | nil,
        environment_id: String,
        initial_events: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::BetaManagedAgentsDeploymentInitialEvent
        ]),
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        name: String,
        paused_reason: Anthropic::Beta::BetaManagedAgentsDeploymentPausedReason | nil,
        resources: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::BetaManagedAgentsSessionResourceConfig
        ]),
        schedule: Anthropic::Beta::BetaManagedAgentsSchedule | nil,
        status: Anthropic::Beta::BetaManagedAgentsDeploymentStatus,
        type: Symbol,
        updated_at: Time,
        vault_ids: ^(Anthropic::Internal::Type::ArrayOf[String]),
        budget: Anthropic::Beta::BetaManagedAgentsBudgetLimit | nil
      }
    end
  end

  def test_run
    response =
      @anthropic.beta.deployments.run(
        "depl_011CZkZcDH3vPqd7xnEfwTai",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaManagedAgentsDeploymentRun
    end

    assert_pattern do
      response => {
        id: String,
        agent: Anthropic::Beta::BetaManagedAgentsAgentReference,
        created_at: Time,
        deployment_id: String,
        error: Anthropic::Beta::BetaManagedAgentsDeploymentRun::Error | nil,
        session_id: String | nil,
        trigger_context: Anthropic::Beta::BetaManagedAgentsTriggerContext,
        type: Symbol
      }
    end
  end

  def test_unpause
    response =
      @anthropic.beta.deployments.unpause(
        "depl_011CZkZcDH3vPqd7xnEfwTai",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaManagedAgentsDeployment
    end

    assert_pattern do
      response => {
        id: String,
        agent: Anthropic::Beta::BetaManagedAgentsAgentReference,
        archived_at: Time | nil,
        async_tools: Anthropic::Beta::BetaManagedAgentsSessionAsyncTools,
        created_at: Time,
        description: String | nil,
        environment_id: String,
        initial_events: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::BetaManagedAgentsDeploymentInitialEvent
        ]),
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        name: String,
        paused_reason: Anthropic::Beta::BetaManagedAgentsDeploymentPausedReason | nil,
        resources: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::BetaManagedAgentsSessionResourceConfig
        ]),
        schedule: Anthropic::Beta::BetaManagedAgentsSchedule | nil,
        status: Anthropic::Beta::BetaManagedAgentsDeploymentStatus,
        type: Symbol,
        updated_at: Time,
        vault_ids: ^(Anthropic::Internal::Type::ArrayOf[String]),
        budget: Anthropic::Beta::BetaManagedAgentsBudgetLimit | nil
      }
    end
  end
end
