# frozen_string_literal: true

require_relative "../../../test_helper"

class Anthropic::Test::Resources::Beta::Bedrock::SessionsTest < Anthropic::Test::ResourceTest
  def test_create_required_params
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).sessions.create(
        agent: "agent_011CZkYpogX7uDKUyvBTophP",
        environment_id: "arn:aws:bedrock-agentcore:us-east-1:111122223333:runtime/example-sandbox-a1b2c3d4e5",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession
    end

    assert_pattern do
      response => {
        id: String,
        agent: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgent,
        archived_at: Time | nil,
        budget: Anthropic::Beta::BetaManagedAgentsBudgetLimit | nil,
        created_at: Time,
        created_by: Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity | nil,
        environment_id: String,
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        outcome_evaluations: ^(Anthropic::Internal::Type::ArrayOf[
          Anthropic::Beta::BetaManagedAgentsOutcomeEvaluationResource
        ]),
        resource_arn: String | nil,
        resources: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResource
        ]),
        stats: Anthropic::Beta::BetaManagedAgentsSessionStats,
        status: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession::Status,
        title: String | nil,
        type: Symbol,
        updated_at: Time,
        usage: Anthropic::Beta::BetaManagedAgentsSessionUsage,
        working_directory: String,
        execution_identity: Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentity | nil
      }
    end
  end

  def test_retrieve
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).sessions.retrieve(
        "sesn_011CZkZAtmR3yMPDzynEDxu7",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession
    end

    assert_pattern do
      response => {
        id: String,
        agent: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgent,
        archived_at: Time | nil,
        budget: Anthropic::Beta::BetaManagedAgentsBudgetLimit | nil,
        created_at: Time,
        created_by: Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity | nil,
        environment_id: String,
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        outcome_evaluations: ^(Anthropic::Internal::Type::ArrayOf[
          Anthropic::Beta::BetaManagedAgentsOutcomeEvaluationResource
        ]),
        resource_arn: String | nil,
        resources: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResource
        ]),
        stats: Anthropic::Beta::BetaManagedAgentsSessionStats,
        status: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession::Status,
        title: String | nil,
        type: Symbol,
        updated_at: Time,
        usage: Anthropic::Beta::BetaManagedAgentsSessionUsage,
        working_directory: String,
        execution_identity: Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentity | nil
      }
    end
  end

  def test_update
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).sessions.update(
        "sesn_011CZkZAtmR3yMPDzynEDxu7",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession
    end

    assert_pattern do
      response => {
        id: String,
        agent: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgent,
        archived_at: Time | nil,
        budget: Anthropic::Beta::BetaManagedAgentsBudgetLimit | nil,
        created_at: Time,
        created_by: Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity | nil,
        environment_id: String,
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        outcome_evaluations: ^(Anthropic::Internal::Type::ArrayOf[
          Anthropic::Beta::BetaManagedAgentsOutcomeEvaluationResource
        ]),
        resource_arn: String | nil,
        resources: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResource
        ]),
        stats: Anthropic::Beta::BetaManagedAgentsSessionStats,
        status: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession::Status,
        title: String | nil,
        type: Symbol,
        updated_at: Time,
        usage: Anthropic::Beta::BetaManagedAgentsSessionUsage,
        working_directory: String,
        execution_identity: Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentity | nil
      }
    end
  end

  def test_list
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).sessions.list(
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Internal::BidirectionalPageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItem
    end

    assert_pattern do
      row => {
        id: String,
        agent: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemAgent,
        archived_at: Time | nil,
        created_at: Time,
        created_by_me: Anthropic::Internal::Type::Boolean,
        resource_arn: String | nil,
        resources: ^(Anthropic::Internal::Type::ArrayOf[
          Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemMemoryStoreResource
        ]),
        status: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItem::Status,
        title: String | nil,
        type: Symbol,
        updated_at: Time,
        usage: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemUsage | nil
      }
    end
  end

  def test_delete
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).sessions.delete(
        "sesn_011CZkZAtmR3yMPDzynEDxu7",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaManagedAgentsDeletedSession
    end

    assert_pattern do
      response => {
        id: String,
        type: Symbol
      }
    end
  end

  def test_archive
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).sessions.archive(
        "sesn_011CZkZAtmR3yMPDzynEDxu7",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession
    end

    assert_pattern do
      response => {
        id: String,
        agent: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgent,
        archived_at: Time | nil,
        budget: Anthropic::Beta::BetaManagedAgentsBudgetLimit | nil,
        created_at: Time,
        created_by: Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity | nil,
        environment_id: String,
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        outcome_evaluations: ^(Anthropic::Internal::Type::ArrayOf[
          Anthropic::Beta::BetaManagedAgentsOutcomeEvaluationResource
        ]),
        resource_arn: String | nil,
        resources: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResource
        ]),
        stats: Anthropic::Beta::BetaManagedAgentsSessionStats,
        status: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession::Status,
        title: String | nil,
        type: Symbol,
        updated_at: Time,
        usage: Anthropic::Beta::BetaManagedAgentsSessionUsage,
        working_directory: String,
        execution_identity: Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentity | nil
      }
    end
  end
end
