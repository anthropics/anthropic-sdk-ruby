# frozen_string_literal: true

require_relative "../../test_helper"

class Anthropic::Test::Resources::Beta::AgentsTest < Anthropic::Test::ResourceTest
  def test_create_required_params
    response =
      @anthropic.beta.agents.create(
        model: {id: Anthropic::Beta::BetaManagedAgentsModel::CLAUDE_OPUS_5_5},
        name: "My First Agent",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaManagedAgentsAgent
    end

    assert_pattern do
      response => {
        id: String,
        archived_at: Time | nil,
        created_at: Time,
        description: String | nil,
        execution_identity: Anthropic::Beta::BetaManagedAgentsExecutionIdentity,
        mcp_servers: ^(Anthropic::Internal::Type::ArrayOf[
          Anthropic::Beta::BetaManagedAgentsMCPServerURLDefinition
        ]),
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        model: Anthropic::Beta::BetaManagedAgentsModelConfig,
        multiagent: Anthropic::Beta::BetaManagedAgentsMultiagent | nil,
        name: String,
        skills: ^(Anthropic::Internal::Type::ArrayOf[union: Anthropic::Beta::BetaManagedAgentsAgent::Skill]),
        system_: String | nil,
        tools: ^(Anthropic::Internal::Type::ArrayOf[union: Anthropic::Beta::BetaManagedAgentsAgent::Tool]),
        type: Symbol,
        updated_at: Time,
        version: Integer
      }
    end
  end

  def test_retrieve
    response =
      @anthropic.beta.agents.retrieve(
        "agent_011CZkYpogX7uDKUyvBTophP",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaManagedAgentsAgent
    end

    assert_pattern do
      response => {
        id: String,
        archived_at: Time | nil,
        created_at: Time,
        description: String | nil,
        execution_identity: Anthropic::Beta::BetaManagedAgentsExecutionIdentity,
        mcp_servers: ^(Anthropic::Internal::Type::ArrayOf[
          Anthropic::Beta::BetaManagedAgentsMCPServerURLDefinition
        ]),
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        model: Anthropic::Beta::BetaManagedAgentsModelConfig,
        multiagent: Anthropic::Beta::BetaManagedAgentsMultiagent | nil,
        name: String,
        skills: ^(Anthropic::Internal::Type::ArrayOf[union: Anthropic::Beta::BetaManagedAgentsAgent::Skill]),
        system_: String | nil,
        tools: ^(Anthropic::Internal::Type::ArrayOf[union: Anthropic::Beta::BetaManagedAgentsAgent::Tool]),
        type: Symbol,
        updated_at: Time,
        version: Integer
      }
    end
  end

  def test_update
    response =
      @anthropic.beta.agents.update(
        "agent_011CZkYpogX7uDKUyvBTophP",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaManagedAgentsAgent
    end

    assert_pattern do
      response => {
        id: String,
        archived_at: Time | nil,
        created_at: Time,
        description: String | nil,
        execution_identity: Anthropic::Beta::BetaManagedAgentsExecutionIdentity,
        mcp_servers: ^(Anthropic::Internal::Type::ArrayOf[
          Anthropic::Beta::BetaManagedAgentsMCPServerURLDefinition
        ]),
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        model: Anthropic::Beta::BetaManagedAgentsModelConfig,
        multiagent: Anthropic::Beta::BetaManagedAgentsMultiagent | nil,
        name: String,
        skills: ^(Anthropic::Internal::Type::ArrayOf[union: Anthropic::Beta::BetaManagedAgentsAgent::Skill]),
        system_: String | nil,
        tools: ^(Anthropic::Internal::Type::ArrayOf[union: Anthropic::Beta::BetaManagedAgentsAgent::Tool]),
        type: Symbol,
        updated_at: Time,
        version: Integer
      }
    end
  end

  def test_list
    response = @anthropic.beta.agents.list(request_options: {extra_query: {beta: "true"}})

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::BetaManagedAgentsAgent
    end

    assert_pattern do
      row => {
        id: String,
        archived_at: Time | nil,
        created_at: Time,
        description: String | nil,
        execution_identity: Anthropic::Beta::BetaManagedAgentsExecutionIdentity,
        mcp_servers: ^(Anthropic::Internal::Type::ArrayOf[
          Anthropic::Beta::BetaManagedAgentsMCPServerURLDefinition
        ]),
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        model: Anthropic::Beta::BetaManagedAgentsModelConfig,
        multiagent: Anthropic::Beta::BetaManagedAgentsMultiagent | nil,
        name: String,
        skills: ^(Anthropic::Internal::Type::ArrayOf[union: Anthropic::Beta::BetaManagedAgentsAgent::Skill]),
        system_: String | nil,
        tools: ^(Anthropic::Internal::Type::ArrayOf[union: Anthropic::Beta::BetaManagedAgentsAgent::Tool]),
        type: Symbol,
        updated_at: Time,
        version: Integer
      }
    end
  end

  def test_archive
    response =
      @anthropic.beta.agents.archive(
        "agent_011CZkYpogX7uDKUyvBTophP",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaManagedAgentsAgent
    end

    assert_pattern do
      response => {
        id: String,
        archived_at: Time | nil,
        created_at: Time,
        description: String | nil,
        execution_identity: Anthropic::Beta::BetaManagedAgentsExecutionIdentity,
        mcp_servers: ^(Anthropic::Internal::Type::ArrayOf[
          Anthropic::Beta::BetaManagedAgentsMCPServerURLDefinition
        ]),
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        model: Anthropic::Beta::BetaManagedAgentsModelConfig,
        multiagent: Anthropic::Beta::BetaManagedAgentsMultiagent | nil,
        name: String,
        skills: ^(Anthropic::Internal::Type::ArrayOf[union: Anthropic::Beta::BetaManagedAgentsAgent::Skill]),
        system_: String | nil,
        tools: ^(Anthropic::Internal::Type::ArrayOf[union: Anthropic::Beta::BetaManagedAgentsAgent::Tool]),
        type: Symbol,
        updated_at: Time,
        version: Integer
      }
    end
  end
end
