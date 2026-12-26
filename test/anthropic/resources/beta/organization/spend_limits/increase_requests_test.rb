# frozen_string_literal: true

require_relative "../../../../test_helper"

class Anthropic::Test::Resources::Beta::Organization::SpendLimits::IncreaseRequestsTest < Anthropic::Test::ResourceTest
  def test_retrieve
    response =
      @anthropic.beta.organization.spend_limits.increase_requests.retrieve(
        "spend_limit_increase_request_id",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequest
    end

    assert_pattern do
      response => {
        id: String,
        actor: Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestActor,
        created_at: Time,
        period: Anthropic::Beta::Organization::BetaSpendLimitPeriod,
        resolution: Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestResolution | nil,
        resolved_at: Time | nil,
        resolved_by: Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestResolvedBy | nil,
        spend_summary: Anthropic::Beta::Organization::BetaSpendSummary | nil,
        status: Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestStatus,
        type: Symbol
      }
    end
  end

  def test_list
    response =
      @anthropic.beta.organization.spend_limits.increase_requests.list(
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequest
    end

    assert_pattern do
      row => {
        id: String,
        actor: Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestActor,
        created_at: Time,
        period: Anthropic::Beta::Organization::BetaSpendLimitPeriod,
        resolution: Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestResolution | nil,
        resolved_at: Time | nil,
        resolved_by: Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestResolvedBy | nil,
        spend_summary: Anthropic::Beta::Organization::BetaSpendSummary | nil,
        status: Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestStatus,
        type: Symbol
      }
    end
  end

  def test_approve_required_params
    response =
      @anthropic.beta.organization.spend_limits.increase_requests.approve(
        "spend_limit_increase_request_id",
        amount: "50000",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Models::Beta::Organization::SpendLimits::IncreaseRequestApproveResponse
    end

    assert_pattern do
      response => {
        id: String,
        actor: Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestActor,
        created_at: Time,
        period: Anthropic::Beta::Organization::BetaSpendLimitPeriod,
        resolution: Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestResolution | nil,
        resolved_at: Time | nil,
        resolved_by: Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestResolvedBy | nil,
        spend_limit: Anthropic::Beta::Organization::BetaSpendLimit | nil,
        spend_summary: Anthropic::Beta::Organization::BetaSpendSummary | nil,
        status: Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestStatus,
        type: Symbol
      }
    end
  end

  def test_deny
    response =
      @anthropic.beta.organization.spend_limits.increase_requests.deny(
        "spend_limit_increase_request_id",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequest
    end

    assert_pattern do
      response => {
        id: String,
        actor: Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestActor,
        created_at: Time,
        period: Anthropic::Beta::Organization::BetaSpendLimitPeriod,
        resolution: Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestResolution | nil,
        resolved_at: Time | nil,
        resolved_by: Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestResolvedBy | nil,
        spend_summary: Anthropic::Beta::Organization::BetaSpendSummary | nil,
        status: Anthropic::Beta::Organization::SpendLimits::BetaSpendLimitIncreaseRequestStatus,
        type: Symbol
      }
    end
  end
end
