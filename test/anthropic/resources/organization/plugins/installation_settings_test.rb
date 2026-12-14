# frozen_string_literal: true

require_relative "../../../test_helper"

class Anthropic::Test::Resources::Organization::Plugins::InstallationSettingsTest < Anthropic::Test::ResourceTest
  def test_update_required_params
    response =
      @anthropic.organization.plugins.installation_settings.update(
        "target",
        plugin_id: "plugin_id",
        installation_preference: :required
      )

    assert_pattern do
      response => Anthropic::Organization::Plugins::PluginInstallationSetting
    end

    assert_pattern do
      response => {
        created_at: Time,
        installation_preference: Anthropic::Organization::PluginInstallationPreference,
        plugin_id: String,
        target: Anthropic::Organization::PluginInstallationTarget,
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_list
    response = @anthropic.organization.plugins.installation_settings.list("plugin_id")

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Organization::Plugins::PluginInstallationSetting
    end

    assert_pattern do
      row => {
        created_at: Time,
        installation_preference: Anthropic::Organization::PluginInstallationPreference,
        plugin_id: String,
        target: Anthropic::Organization::PluginInstallationTarget,
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_remove_required_params
    response = @anthropic.organization.plugins.installation_settings.remove("target", plugin_id: "plugin_id")

    assert_pattern do
      response => Anthropic::Organization::Plugins::DeletedPluginInstallationSetting
    end

    assert_pattern do
      response => {
        plugin_id: String,
        target: Anthropic::Organization::PluginInstallationTarget,
        type: Symbol
      }
    end
  end
end
