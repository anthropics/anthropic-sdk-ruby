# frozen_string_literal: true

require_relative "../../../../../test_helper"

class Anthropic::Test::Resources::Beta::Organization::Apps::Projects::TagsTest < Anthropic::Test::ResourceTest
  def test_retrieve
    response =
      @anthropic.beta.organization.apps.projects.tags.retrieve(
        "claude_project_id",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::Apps::Projects::BetaProjectTags
    end

    assert_pattern do
      response => {
        claude_project_id: String,
        tags: ^(Anthropic::Internal::Type::HashOf[String]),
        type: Symbol
      }
    end
  end

  def test_update_required_params
    response =
      @anthropic.beta.organization.apps.projects.tags.update(
        "claude_project_id",
        tags: {foo: "x"},
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::Apps::Projects::BetaProjectTags
    end

    assert_pattern do
      response => {
        claude_project_id: String,
        tags: ^(Anthropic::Internal::Type::HashOf[String]),
        type: Symbol
      }
    end
  end
end
