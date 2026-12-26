# frozen_string_literal: true

require_relative "../../../../test_helper"

class Anthropic::Test::Resources::Beta::Organization::Apps::ProjectTagKeysTest < Anthropic::Test::ResourceTest
  def test_retrieve
    response =
      @anthropic.beta.organization.apps.project_tag_keys.retrieve(
        "project_tag_key_id",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::Apps::BetaProjectTagKey
    end

    assert_pattern do
      response => {
        id: String,
        allow_any_value: Anthropic::Internal::Type::Boolean,
        allow_on_chats_and_sessions: Anthropic::Internal::Type::Boolean,
        archived_at: Time | nil,
        created_at: Time,
        key: String,
        type: Symbol
      }
    end
  end

  def test_list
    response =
      @anthropic.beta.organization.apps.project_tag_keys.list(request_options: {extra_query: {beta: "true"}})

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::Organization::Apps::BetaProjectTagKey
    end

    assert_pattern do
      row => {
        id: String,
        allow_any_value: Anthropic::Internal::Type::Boolean,
        allow_on_chats_and_sessions: Anthropic::Internal::Type::Boolean,
        archived_at: Time | nil,
        created_at: Time,
        key: String,
        type: Symbol
      }
    end
  end
end
