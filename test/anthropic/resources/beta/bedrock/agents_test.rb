# frozen_string_literal: true

require_relative "../../../test_helper"

class Anthropic::Test::Resources::Beta::Bedrock::AgentsTest < Anthropic::Test::ResourceTest
  def test_create_required_params
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).agents.create(
        execution_identity: {role_arn: "arn:aws:iam::111122223333:role/ExampleAgentRole", type: :aws_role},
        model: "us.anthropic.claude-sonnet-5-5",
        name: "My First Agent",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgent
    end

    assert_pattern do
      response => {
        id: String,
        archived_at: Time | nil,
        created_at: Time,
        created_by: Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity | nil,
        description: String | nil,
        mcp_servers: ^(Anthropic::Internal::Type::ArrayOf[
          Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServer
        ]),
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        model: Anthropic::Beta::BetaManagedAgentsModelConfig,
        multiagent: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinator | nil,
        name: String,
        resource_arn: String | nil,
        skills: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkill
        ]),
        system_: String | nil,
        tools: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentTool
        ]),
        type: Symbol,
        updated_at: Time,
        version: Integer,
        execution_identity: Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentity | nil
      }
    end
  end

  def test_retrieve
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).agents.retrieve(
        "agent_011CZkYpogX7uDKUyvBTophP",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgent
    end

    assert_pattern do
      response => {
        id: String,
        archived_at: Time | nil,
        created_at: Time,
        created_by: Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity | nil,
        description: String | nil,
        mcp_servers: ^(Anthropic::Internal::Type::ArrayOf[
          Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServer
        ]),
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        model: Anthropic::Beta::BetaManagedAgentsModelConfig,
        multiagent: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinator | nil,
        name: String,
        resource_arn: String | nil,
        skills: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkill
        ]),
        system_: String | nil,
        tools: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentTool
        ]),
        type: Symbol,
        updated_at: Time,
        version: Integer,
        execution_identity: Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentity | nil
      }
    end
  end

  def test_update
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).agents.update(
        "agent_011CZkYpogX7uDKUyvBTophP",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgent
    end

    assert_pattern do
      response => {
        id: String,
        archived_at: Time | nil,
        created_at: Time,
        created_by: Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity | nil,
        description: String | nil,
        mcp_servers: ^(Anthropic::Internal::Type::ArrayOf[
          Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServer
        ]),
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        model: Anthropic::Beta::BetaManagedAgentsModelConfig,
        multiagent: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinator | nil,
        name: String,
        resource_arn: String | nil,
        skills: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkill
        ]),
        system_: String | nil,
        tools: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentTool
        ]),
        type: Symbol,
        updated_at: Time,
        version: Integer,
        execution_identity: Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentity | nil
      }
    end
  end

  def test_list
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).agents.list(
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentListItem
    end

    assert_pattern do
      row => {
        id: String,
        archived_at: Time | nil,
        created_at: Time,
        model: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentListItemModel,
        name: String,
        resource_arn: String | nil,
        type: Symbol,
        updated_at: Time,
        version: Integer
      }
    end
  end

  def test_archive
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).agents.archive(
        "agent_011CZkYpogX7uDKUyvBTophP",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgent
    end

    assert_pattern do
      response => {
        id: String,
        archived_at: Time | nil,
        created_at: Time,
        created_by: Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity | nil,
        description: String | nil,
        mcp_servers: ^(Anthropic::Internal::Type::ArrayOf[
          Anthropic::Beta::Bedrock::BetaManagedAgentsAWSAgentCoreGatewayMCPServer
        ]),
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        model: Anthropic::Beta::BetaManagedAgentsModelConfig,
        multiagent: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentCoordinator | nil,
        name: String,
        resource_arn: String | nil,
        skills: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkill
        ]),
        system_: String | nil,
        tools: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentTool
        ]),
        type: Symbol,
        updated_at: Time,
        version: Integer,
        execution_identity: Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentity | nil
      }
    end
  end
end
