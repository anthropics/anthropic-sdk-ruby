# frozen_string_literal: true

require_relative "../../../test_helper"

class Anthropic::Test::Resources::Beta::Organization::ConnectorsTest < Anthropic::Test::ResourceTest
  def test_retrieve
    response =
      @anthropic.beta.organization.connectors.retrieve(
        "connector_id",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::BetaConnector
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        created_by: Anthropic::Beta::Organization::BetaConnector::CreatedBy | nil,
        directory_connector: Anthropic::Beta::Organization::BetaDirectoryConnector | nil,
        enabled: Anthropic::Internal::Type::Boolean,
        installation_source: Anthropic::Beta::Organization::BetaConnector::InstallationSource,
        managed_auth: Anthropic::Internal::Type::Boolean,
        name: String | nil,
        tool_policies: ^(Anthropic::Internal::Type::ArrayOf[
          Anthropic::Beta::Organization::BetaConnectorToolPolicy
        ]),
        type: Symbol,
        updated_at: Time,
        updated_by: Anthropic::Beta::Organization::BetaConnector::UpdatedBy | nil,
        url: String | nil
      }
    end
  end

  def test_list
    response = @anthropic.beta.organization.connectors.list(request_options: {extra_query: {beta: "true"}})

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::Organization::BetaConnector
    end

    assert_pattern do
      row => {
        id: String,
        created_at: Time,
        created_by: Anthropic::Beta::Organization::BetaConnector::CreatedBy | nil,
        directory_connector: Anthropic::Beta::Organization::BetaDirectoryConnector | nil,
        enabled: Anthropic::Internal::Type::Boolean,
        installation_source: Anthropic::Beta::Organization::BetaConnector::InstallationSource,
        managed_auth: Anthropic::Internal::Type::Boolean,
        name: String | nil,
        tool_policies: ^(Anthropic::Internal::Type::ArrayOf[
          Anthropic::Beta::Organization::BetaConnectorToolPolicy
        ]),
        type: Symbol,
        updated_at: Time,
        updated_by: Anthropic::Beta::Organization::BetaConnector::UpdatedBy | nil,
        url: String | nil
      }
    end
  end
end
