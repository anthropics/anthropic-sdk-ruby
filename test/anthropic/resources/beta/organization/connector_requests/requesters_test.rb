# frozen_string_literal: true

require_relative "../../../../test_helper"

class Anthropic::Test::Resources::Beta::Organization::ConnectorRequests::RequestersTest < Anthropic::Test::ResourceTest
  def test_list
    response =
      @anthropic.beta.organization.connector_requests.requesters.list(
        "directory_connector_id",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::Organization::ConnectorRequests::BetaConnectorRequestRequester
    end

    assert_pattern do
      row => {
        actor: Anthropic::Beta::Organization::ConnectorRequests::BetaConnectorRequestRequester::Actor,
        created_at: Time,
        directory_connector_id: String,
        resolution_id: String | nil,
        resolved_at: Time | nil,
        resolved_by: Anthropic::Beta::Organization::BetaConnectorRequestResolvedBy | nil,
        status: Anthropic::Beta::Organization::BetaConnectorRequestStatus,
        type: Symbol
      }
    end
  end
end
