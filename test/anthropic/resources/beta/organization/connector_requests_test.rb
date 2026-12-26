# frozen_string_literal: true

require_relative "../../../test_helper"

class Anthropic::Test::Resources::Beta::Organization::ConnectorRequestsTest < Anthropic::Test::ResourceTest
  def test_retrieve
    response =
      @anthropic.beta.organization.connector_requests.retrieve(
        "directory_connector_id",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::BetaConnectorRequest
    end

    assert_pattern do
      response => {
        blocked: Anthropic::Internal::Type::Boolean,
        connector_id: String | nil,
        created_at: Time,
        directory_connector: Anthropic::Beta::Organization::BetaDirectoryConnector,
        latest_requested_at: Time,
        resolution_id: String | nil,
        resolved_at: Time | nil,
        resolved_by: Anthropic::Beta::Organization::BetaConnectorRequestResolvedBy | nil,
        status: Anthropic::Beta::Organization::BetaConnectorRequestStatus,
        type: Symbol
      }
    end
  end

  def test_list
    response =
      @anthropic.beta.organization.connector_requests.list(request_options: {extra_query: {beta: "true"}})

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::Organization::BetaConnectorRequest
    end

    assert_pattern do
      row => {
        blocked: Anthropic::Internal::Type::Boolean,
        connector_id: String | nil,
        created_at: Time,
        directory_connector: Anthropic::Beta::Organization::BetaDirectoryConnector,
        latest_requested_at: Time,
        resolution_id: String | nil,
        resolved_at: Time | nil,
        resolved_by: Anthropic::Beta::Organization::BetaConnectorRequestResolvedBy | nil,
        status: Anthropic::Beta::Organization::BetaConnectorRequestStatus,
        type: Symbol
      }
    end
  end

  def test_approve
    response =
      @anthropic.beta.organization.connector_requests.approve(
        "directory_connector_id",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::BetaConnectorRequest
    end

    assert_pattern do
      response => {
        blocked: Anthropic::Internal::Type::Boolean,
        connector_id: String | nil,
        created_at: Time,
        directory_connector: Anthropic::Beta::Organization::BetaDirectoryConnector,
        latest_requested_at: Time,
        resolution_id: String | nil,
        resolved_at: Time | nil,
        resolved_by: Anthropic::Beta::Organization::BetaConnectorRequestResolvedBy | nil,
        status: Anthropic::Beta::Organization::BetaConnectorRequestStatus,
        type: Symbol
      }
    end
  end

  def test_deny
    response =
      @anthropic.beta.organization.connector_requests.deny(
        "directory_connector_id",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::BetaConnectorRequest
    end

    assert_pattern do
      response => {
        blocked: Anthropic::Internal::Type::Boolean,
        connector_id: String | nil,
        created_at: Time,
        directory_connector: Anthropic::Beta::Organization::BetaDirectoryConnector,
        latest_requested_at: Time,
        resolution_id: String | nil,
        resolved_at: Time | nil,
        resolved_by: Anthropic::Beta::Organization::BetaConnectorRequestResolvedBy | nil,
        status: Anthropic::Beta::Organization::BetaConnectorRequestStatus,
        type: Symbol
      }
    end
  end
end
