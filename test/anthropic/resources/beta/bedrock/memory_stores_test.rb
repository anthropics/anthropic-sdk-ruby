# frozen_string_literal: true

require_relative "../../../test_helper"

class Anthropic::Test::Resources::Beta::Bedrock::MemoryStoresTest < Anthropic::Test::ResourceTest
  def test_create_required_params
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).memory_stores.create(
        name: "User Preferences",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStore
    end

    assert_pattern do
      response => {
        id: String,
        archived_at: Time | nil,
        backend: Anthropic::Beta::Bedrock::BetaManagedAgentsManagedMemoryStoreBackend,
        created_at: Time,
        created_by: Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity | nil,
        description: String,
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        name: String,
        resource_arn: String | nil,
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_retrieve
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).memory_stores.retrieve(
        "memstore_01Wf3kQ8tZxB2mVr7HcJ4aNd",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStore
    end

    assert_pattern do
      response => {
        id: String,
        archived_at: Time | nil,
        backend: Anthropic::Beta::Bedrock::BetaManagedAgentsManagedMemoryStoreBackend,
        created_at: Time,
        created_by: Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity | nil,
        description: String,
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        name: String,
        resource_arn: String | nil,
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_update
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).memory_stores.update(
        "memstore_01Wf3kQ8tZxB2mVr7HcJ4aNd",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStore
    end

    assert_pattern do
      response => {
        id: String,
        archived_at: Time | nil,
        backend: Anthropic::Beta::Bedrock::BetaManagedAgentsManagedMemoryStoreBackend,
        created_at: Time,
        created_by: Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity | nil,
        description: String,
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        name: String,
        resource_arn: String | nil,
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_list
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).memory_stores.list(
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreListItem
    end

    assert_pattern do
      row => {
        id: String,
        archived_at: Time | nil,
        created_at: Time,
        created_by_me: Anthropic::Internal::Type::Boolean,
        name: String,
        resource_arn: String | nil,
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_delete
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).memory_stores.delete(
        "memstore_01Wf3kQ8tZxB2mVr7HcJ4aNd",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaManagedAgentsDeletedMemoryStore
    end

    assert_pattern do
      response => {
        id: String,
        type: Symbol
      }
    end
  end

  def test_archive
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).memory_stores.archive(
        "memstore_01Wf3kQ8tZxB2mVr7HcJ4aNd",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStore
    end

    assert_pattern do
      response => {
        id: String,
        archived_at: Time | nil,
        backend: Anthropic::Beta::Bedrock::BetaManagedAgentsManagedMemoryStoreBackend,
        created_at: Time,
        created_by: Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity | nil,
        description: String,
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        name: String,
        resource_arn: String | nil,
        type: Symbol,
        updated_at: Time
      }
    end
  end
end
