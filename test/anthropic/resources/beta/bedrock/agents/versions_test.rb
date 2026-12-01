# frozen_string_literal: true

require_relative "../../../../test_helper"

class Anthropic::Test::Resources::Beta::Bedrock::Agents::VersionsTest < Anthropic::Test::ResourceTest
  def test_list
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).agents.versions.list(
        "agent_011CZkYpogX7uDKUyvBTophP",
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
end
