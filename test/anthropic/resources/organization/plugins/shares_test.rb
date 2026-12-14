# frozen_string_literal: true

require_relative "../../../test_helper"

class Anthropic::Test::Resources::Organization::Plugins::SharesTest < Anthropic::Test::ResourceTest
  def test_list
    response = @anthropic.organization.plugins.shares.list("plugin_id")

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Organization::Plugins::PluginShare
    end

    assert_pattern do
      row => {
        granted_at: Time,
        plugin_id: String,
        target: Anthropic::Organization::PluginShareTarget,
        type: Symbol
      }
    end
  end
end
