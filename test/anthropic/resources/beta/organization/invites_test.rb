# frozen_string_literal: true

require_relative "../../../test_helper"

class Anthropic::Test::Resources::Beta::Organization::InvitesTest < Anthropic::Test::ResourceTest
  def test_create_required_params
    response =
      @anthropic.beta.organization.invites.create(
        email: "user@example.com",
        role: :user,
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::BetaOrganizationInvite
    end

    assert_pattern do
      response => {
        id: String,
        accepted_at: Time | nil,
        email: String,
        expires_at: Time,
        invited_at: Time,
        rbac_group_ids: ^(Anthropic::Internal::Type::ArrayOf[String]),
        role: Anthropic::Beta::BetaOrganizationRole,
        status: Anthropic::Beta::Organization::BetaOrganizationInvite::Status,
        type: Symbol
      }
    end
  end

  def test_retrieve
    response =
      @anthropic.beta.organization.invites.retrieve(
        "invite_id",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::BetaOrganizationInvite
    end

    assert_pattern do
      response => {
        id: String,
        accepted_at: Time | nil,
        email: String,
        expires_at: Time,
        invited_at: Time,
        rbac_group_ids: ^(Anthropic::Internal::Type::ArrayOf[String]),
        role: Anthropic::Beta::BetaOrganizationRole,
        status: Anthropic::Beta::Organization::BetaOrganizationInvite::Status,
        type: Symbol
      }
    end
  end

  def test_list
    response = @anthropic.beta.organization.invites.list(request_options: {extra_query: {beta: "true"}})

    assert_pattern do
      response => Anthropic::Internal::Page
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::Organization::BetaOrganizationInvite
    end

    assert_pattern do
      row => {
        id: String,
        accepted_at: Time | nil,
        email: String,
        expires_at: Time,
        invited_at: Time,
        rbac_group_ids: ^(Anthropic::Internal::Type::ArrayOf[String]),
        role: Anthropic::Beta::BetaOrganizationRole,
        status: Anthropic::Beta::Organization::BetaOrganizationInvite::Status,
        type: Symbol
      }
    end
  end

  def test_delete
    response =
      @anthropic.beta.organization.invites.delete("invite_id", request_options: {extra_query: {beta: "true"}})

    assert_pattern do
      response => Anthropic::Models::Beta::Organization::InviteDeleteResponse
    end

    assert_pattern do
      response => {
        id: String,
        invite_id: String,
        type: Symbol
      }
    end
  end
end
