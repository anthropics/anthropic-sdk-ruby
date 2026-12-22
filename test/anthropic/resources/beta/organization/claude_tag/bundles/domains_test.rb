# frozen_string_literal: true

require_relative "../../../../../test_helper"

class Anthropic::Test::Resources::Beta::Organization::ClaudeTag::Bundles::DomainsTest < Anthropic::Test::ResourceTest
  def test_create_required_params
    response =
      @anthropic.beta.organization.claude_tag.bundles.domains.create(
        "capp_011CZkZjLP1cWxj5EtMmdgbq",
        action: {type: :allow},
        match: {hosts: ["example.com"]},
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomain
    end

    assert_pattern do
      response => {
        id: String,
        action: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAction,
        bundle_id: String,
        created_at: Time,
        match: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatch,
        read_only: Anthropic::Internal::Type::Boolean,
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_retrieve_required_params
    response =
      @anthropic.beta.organization.claude_tag.bundles.domains.retrieve(
        "apr_01SvpyRQK3nN6eH9uhRA7n1q",
        bundle_id: "capp_011CZkZjLP1cWxj5EtMmdgbq",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomain
    end

    assert_pattern do
      response => {
        id: String,
        action: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAction,
        bundle_id: String,
        created_at: Time,
        match: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatch,
        read_only: Anthropic::Internal::Type::Boolean,
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_update_required_params
    response =
      @anthropic.beta.organization.claude_tag.bundles.domains.update(
        "apr_01SvpyRQK3nN6eH9uhRA7n1q",
        bundle_id: "capp_011CZkZjLP1cWxj5EtMmdgbq",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomain
    end

    assert_pattern do
      response => {
        id: String,
        action: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAction,
        bundle_id: String,
        created_at: Time,
        match: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatch,
        read_only: Anthropic::Internal::Type::Boolean,
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_list
    response =
      @anthropic.beta.organization.claude_tag.bundles.domains.list(
        "capp_011CZkZjLP1cWxj5EtMmdgbq",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomain
    end

    assert_pattern do
      row => {
        id: String,
        action: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAction,
        bundle_id: String,
        created_at: Time,
        match: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatch,
        read_only: Anthropic::Internal::Type::Boolean,
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_delete_required_params
    response =
      @anthropic.beta.organization.claude_tag.bundles.domains.delete(
        "apr_01SvpyRQK3nN6eH9uhRA7n1q",
        bundle_id: "capp_011CZkZjLP1cWxj5EtMmdgbq",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagDeletedBundleDomain
    end

    assert_pattern do
      response => {
        bundle_domain_id: String,
        type: Symbol
      }
    end
  end
end
