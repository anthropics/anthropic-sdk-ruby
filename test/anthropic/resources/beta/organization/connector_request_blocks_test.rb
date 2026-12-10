# frozen_string_literal: true

require_relative "../../../test_helper"

class Anthropic::Test::Resources::Beta::Organization::ConnectorRequestBlocksTest < Anthropic::Test::ResourceTest
  def test_retrieve
    response =
      @anthropic.beta.organization.connector_request_blocks.retrieve(
        "directory_connector_id",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::BetaConnectorRequestBlock
    end

    assert_pattern do
      response => {
        created_at: Time,
        directory_connector: Anthropic::Beta::Organization::BetaDirectoryConnector,
        type: Symbol
      }
    end
  end

  def test_list
    response =
      @anthropic.beta.organization.connector_request_blocks.list(
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::Organization::BetaConnectorRequestBlock
    end

    assert_pattern do
      row => {
        created_at: Time,
        directory_connector: Anthropic::Beta::Organization::BetaDirectoryConnector,
        type: Symbol
      }
    end
  end

  def test_delete
    response =
      @anthropic.beta.organization.connector_request_blocks.delete(
        "directory_connector_id",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::BetaDeletedConnectorRequestBlock
    end

    assert_pattern do
      response => {
        directory_connector_id: String,
        type: Symbol
      }
    end
  end

  def test_set
    response =
      @anthropic.beta.organization.connector_request_blocks.set(
        "directory_connector_id",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::BetaConnectorRequestBlock
    end

    assert_pattern do
      response => {
        created_at: Time,
        directory_connector: Anthropic::Beta::Organization::BetaDirectoryConnector,
        type: Symbol
      }
    end
  end
end
