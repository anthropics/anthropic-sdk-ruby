# frozen_string_literal: true

require_relative "../../../../../test_helper"

class Anthropic::Test::Resources::Beta::Organization::ClaudeTag::Bundles::RepositoriesTest < Anthropic::Test::ResourceTest
  def test_retrieve
    response =
      @anthropic.beta.organization.claude_tag.bundles.repositories.retrieve(
        "capp_011CZkZjLP1cWxj5EtMmdgbq",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleRepositories
    end

    assert_pattern do
      response => {
        bundle_id: String,
        read_only_repositories: ^(Anthropic::Internal::Type::ArrayOf[String]),
        repositories: ^(Anthropic::Internal::Type::ArrayOf[String]),
        type: Symbol
      }
    end
  end

  def test_update
    response =
      @anthropic.beta.organization.claude_tag.bundles.repositories.update(
        "capp_011CZkZjLP1cWxj5EtMmdgbq",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleRepositories
    end

    assert_pattern do
      response => {
        bundle_id: String,
        read_only_repositories: ^(Anthropic::Internal::Type::ArrayOf[String]),
        repositories: ^(Anthropic::Internal::Type::ArrayOf[String]),
        type: Symbol
      }
    end
  end
end
