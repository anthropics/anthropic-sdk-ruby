# frozen_string_literal: true

require_relative "../../../test_helper"

class Anthropic::Test::Resources::Beta::UserProfiles::EligibilityListsTest < Anthropic::Test::ResourceTest
  def test_retrieve
    response =
      @anthropic.beta.user_profiles.eligibility_lists.retrieve(
        "elst_011CZkZEw1jJdr7oATSiWoB2",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::UserProfiles::BetaEligibilityList
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        file: Anthropic::Beta::UserProfiles::BetaEligibilityListFile,
        policy: String,
        type: Symbol
      }
    end
  end

  def test_list_required_params
    response =
      @anthropic.beta.user_profiles.eligibility_lists.list(
        policy: "policy",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::UserProfiles::BetaEligibilityList
    end

    assert_pattern do
      row => {
        id: String,
        created_at: Time,
        file: Anthropic::Beta::UserProfiles::BetaEligibilityListFile,
        policy: String,
        type: Symbol
      }
    end
  end

  def test_download
    response =
      @anthropic.beta.user_profiles.eligibility_lists.download(
        "elst_011CZkZEw1jJdr7oATSiWoB2",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => StringIO
    end
  end
end
