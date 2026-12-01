# frozen_string_literal: true

require_relative "../../../../test_helper"

class Anthropic::Test::Resources::Beta::Bedrock::Sessions::ThreadsTest < Anthropic::Test::ResourceTest
  def test_retrieve_required_params
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).sessions.threads.retrieve(
        "sthr_011CZkZVWa6oJjw1rgXZpnBt",
        session_id: "sesn_011CZkZAtmR3yMPDzynEDxu7",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionThread
    end

    assert_pattern do
      response => {
        id: String,
        agent: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionThreadAgent,
        archived_at: Time | nil,
        created_at: Time,
        parent_thread_id: String | nil,
        session_id: String,
        stats: Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStats | nil,
        status: Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatus,
        type: Symbol,
        updated_at: Time,
        usage: Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadUsage | nil
      }
    end
  end

  def test_list
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).sessions.threads.list(
        "sesn_011CZkZAtmR3yMPDzynEDxu7",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionThread
    end

    assert_pattern do
      row => {
        id: String,
        agent: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionThreadAgent,
        archived_at: Time | nil,
        created_at: Time,
        parent_thread_id: String | nil,
        session_id: String,
        stats: Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStats | nil,
        status: Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatus,
        type: Symbol,
        updated_at: Time,
        usage: Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadUsage | nil
      }
    end
  end

  def test_archive_required_params
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).sessions.threads.archive(
        "sthr_011CZkZVWa6oJjw1rgXZpnBt",
        session_id: "sesn_011CZkZAtmR3yMPDzynEDxu7",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionThread
    end

    assert_pattern do
      response => {
        id: String,
        agent: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionThreadAgent,
        archived_at: Time | nil,
        created_at: Time,
        parent_thread_id: String | nil,
        session_id: String,
        stats: Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStats | nil,
        status: Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatus,
        type: Symbol,
        updated_at: Time,
        usage: Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadUsage | nil
      }
    end
  end
end
