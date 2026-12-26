# frozen_string_literal: true

require_relative "../../../../test_helper"

class Anthropic::Test::Resources::Beta::Organization::Connectors::RBACRolesTest < Anthropic::Test::ResourceTest
  def test_list
    response =
      @anthropic.beta.organization.connectors.rbac_roles.list(
        "connector_id",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole
    end

    assert_pattern do
      row => {
        connector_id: String,
        granted_via: Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole::GrantedVia | nil,
        permission: Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole::Permission,
        rbac_role_id: String,
        type: Symbol
      }
    end
  end
end
