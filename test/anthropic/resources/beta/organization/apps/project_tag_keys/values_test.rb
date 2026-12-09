# frozen_string_literal: true

require_relative "../../../../../test_helper"

class Anthropic::Test::Resources::Beta::Organization::Apps::ProjectTagKeys::ValuesTest < Anthropic::Test::ResourceTest
  def test_create_required_params
    response =
      @anthropic.beta.organization.apps.project_tag_keys.values.create(
        "project_tag_key_id",
        value: "x",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::Apps::ProjectTagKeys::BetaProjectTagValue
    end

    assert_pattern do
      response => {
        archived_at: Time | nil,
        created_at: Time,
        project_tag_key_id: String,
        type: Symbol,
        value: String
      }
    end
  end

  def test_list
    response =
      @anthropic.beta.organization.apps.project_tag_keys.values.list(
        "project_tag_key_id",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::Organization::Apps::ProjectTagKeys::BetaProjectTagValue
    end

    assert_pattern do
      row => {
        archived_at: Time | nil,
        created_at: Time,
        project_tag_key_id: String,
        type: Symbol,
        value: String
      }
    end
  end
end
