# frozen_string_literal: true

require_relative "../../test_helper"

class Anthropic::Test::Resources::Beta::SkillsTest < Anthropic::Test::ResourceTest
  def test_create_required_params
    response =
      @anthropic.beta.skills.create(
        files: [StringIO.new("Example data")],
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaSkill
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        display_name: String,
        latest_version_id: String,
        source: Anthropic::Beta::BetaSkillSource,
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_retrieve
    response = @anthropic.beta.skills.retrieve("skill_id", request_options: {extra_query: {beta: "true"}})

    assert_pattern do
      response => Anthropic::Beta::BetaSkill
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        display_name: String,
        latest_version_id: String,
        source: Anthropic::Beta::BetaSkillSource,
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_list
    response = @anthropic.beta.skills.list(request_options: {extra_query: {beta: "true"}})

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::BetaSkill
    end

    assert_pattern do
      row => {
        id: String,
        created_at: Time,
        display_name: String,
        latest_version_id: String,
        source: Anthropic::Beta::BetaSkillSource,
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_delete
    response = @anthropic.beta.skills.delete("skill_id", request_options: {extra_query: {beta: "true"}})

    assert_pattern do
      response => Anthropic::Beta::BetaDeletedSkill
    end

    assert_pattern do
      response => {
        id: String,
        skill_id: String,
        type: Symbol
      }
    end
  end
end
