# frozen_string_literal: true

require_relative "../../../../test_helper"

class Anthropic::Test::Resources::Beta::Organization::Analytics::ProjectsTest < Anthropic::Test::ResourceTest
  def test_list
    response =
      @anthropic.beta.organization.analytics.projects.list(request_options: {extra_query: {beta: "true"}})

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::Organization::BetaAnalyticsSessionProjectActivity
    end

    assert_pattern do
      row => {
        attributed_list_price: String | nil,
        created_at: Time | nil,
        created_by: Anthropic::Beta::Organization::BetaAnalyticsProjectCreatorActor | nil,
        currency: String | nil,
        distinct_session_count: Integer | nil,
        distinct_user_count: Integer,
        estimated_overage_spend: String | nil,
        message_count: Integer,
        project_id: String,
        project_name: String | nil,
        project_status: Anthropic::Beta::Organization::BetaAnalyticsSessionProjectStatus | nil,
        product: String | nil,
        rbac_group_id: String | nil,
        rbac_group_name: String | nil,
        user_id: String | nil
      }
    end
  end
end
