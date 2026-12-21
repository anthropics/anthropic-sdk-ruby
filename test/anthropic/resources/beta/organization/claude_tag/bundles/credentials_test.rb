# frozen_string_literal: true

require_relative "../../../../../test_helper"

class Anthropic::Test::Resources::Beta::Organization::ClaudeTag::Bundles::CredentialsTest < Anthropic::Test::ResourceTest
  def test_create_required_params
    response =
      @anthropic.beta.organization.claude_tag.bundles.credentials.create(
        "capp_011CZkZjLP1cWxj5EtMmdgbq",
        allowed_hosts: ["api.example.com"],
        auth: {headers: [{name: "Authorization", value: "Bearer YOUR_TOKEN"}], type: :bearer},
        display_name: "Internal billing API",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredential
    end

    assert_pattern do
      response => {
        id: String,
        allowed_hosts: ^(Anthropic::Internal::Type::ArrayOf[String]),
        auth: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth,
        bundle_id: String,
        created_at: Time,
        display_name: String,
        last_used_at: Time | nil,
        path_prefixes: ^(Anthropic::Internal::Type::ArrayOf[String]) | nil,
        read_only: Anthropic::Internal::Type::Boolean,
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_retrieve_required_params
    response =
      @anthropic.beta.organization.claude_tag.bundles.credentials.retrieve(
        "apc_01SvpyRQK3nN6eH9uhRA7n1q",
        bundle_id: "capp_011CZkZjLP1cWxj5EtMmdgbq",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredential
    end

    assert_pattern do
      response => {
        id: String,
        allowed_hosts: ^(Anthropic::Internal::Type::ArrayOf[String]),
        auth: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth,
        bundle_id: String,
        created_at: Time,
        display_name: String,
        last_used_at: Time | nil,
        path_prefixes: ^(Anthropic::Internal::Type::ArrayOf[String]) | nil,
        read_only: Anthropic::Internal::Type::Boolean,
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_update_required_params
    response =
      @anthropic.beta.organization.claude_tag.bundles.credentials.update(
        "apc_01SvpyRQK3nN6eH9uhRA7n1q",
        bundle_id: "capp_011CZkZjLP1cWxj5EtMmdgbq",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredential
    end

    assert_pattern do
      response => {
        id: String,
        allowed_hosts: ^(Anthropic::Internal::Type::ArrayOf[String]),
        auth: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth,
        bundle_id: String,
        created_at: Time,
        display_name: String,
        last_used_at: Time | nil,
        path_prefixes: ^(Anthropic::Internal::Type::ArrayOf[String]) | nil,
        read_only: Anthropic::Internal::Type::Boolean,
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_list
    response =
      @anthropic.beta.organization.claude_tag.bundles.credentials.list(
        "capp_011CZkZjLP1cWxj5EtMmdgbq",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredential
    end

    assert_pattern do
      row => {
        id: String,
        allowed_hosts: ^(Anthropic::Internal::Type::ArrayOf[String]),
        auth: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuth,
        bundle_id: String,
        created_at: Time,
        display_name: String,
        last_used_at: Time | nil,
        path_prefixes: ^(Anthropic::Internal::Type::ArrayOf[String]) | nil,
        read_only: Anthropic::Internal::Type::Boolean,
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_delete_required_params
    response =
      @anthropic.beta.organization.claude_tag.bundles.credentials.delete(
        "apc_01SvpyRQK3nN6eH9uhRA7n1q",
        bundle_id: "capp_011CZkZjLP1cWxj5EtMmdgbq",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagDeletedBundleCredential
    end

    assert_pattern do
      response => {
        bundle_credential_id: String,
        type: Symbol
      }
    end
  end
end
