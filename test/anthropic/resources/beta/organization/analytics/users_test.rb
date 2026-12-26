# frozen_string_literal: true

require_relative "../../../../test_helper"

class Anthropic::Test::Resources::Beta::Organization::Analytics::UsersTest < Anthropic::Test::ResourceTest
  def test_list
    response =
      @anthropic.beta.organization.analytics.users.list(request_options: {extra_query: {beta: "true"}})

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::Organization::BetaAnalyticsUserActivity
    end

    assert_pattern do
      row => {
        chat_metrics: Anthropic::Beta::Organization::BetaAnalyticsChatMetrics,
        claude_apps_tagged_request_count: Integer | nil,
        claude_code_metrics: Anthropic::Beta::Organization::BetaAnalyticsClaudeCodeMetrics,
        connector_file_download_count: Integer | nil,
        connector_file_upload_count: Integer | nil,
        cowork_metrics: Anthropic::Beta::Organization::BetaAnalyticsCoworkMetrics,
        design_metrics: Anthropic::Beta::Organization::BetaAnalyticsDesignMetrics,
        distinct_user_count: Integer | nil,
        office_metrics: Anthropic::Beta::Organization::BetaAnalyticsOfficeMetrics,
        science_metrics: Anthropic::Beta::Organization::BetaAnalyticsScienceMetrics,
        user: Anthropic::Beta::Organization::BetaAnalyticsUser | nil,
        web_search_count: Integer,
        chat_cowork_unified_metrics: Anthropic::Beta::Organization::BetaAnalyticsChatCoworkUnifiedMetrics | nil,
        claude_tag_metrics: Anthropic::Beta::Organization::BetaAnalyticsClaudeTagMetrics | nil,
        last_activity_date: Date | nil,
        rbac_group_id: String | nil,
        rbac_group_name: String | nil
      }
    end
  end
end
