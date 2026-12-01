# frozen_string_literal: true

require_relative "../../../../test_helper"

class Anthropic::Test::Resources::Beta::Bedrock::MemoryStores::MemoriesTest < Anthropic::Test::ResourceTest
  def test_create_required_params
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).memory_stores.memories.create(
        "memstore_01Wf3kQ8tZxB2mVr7HcJ4aNd",
        content: "content",
        path: "/P",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::MemoryStores::BetaManagedAgentsMemory
    end

    assert_pattern do
      response => {
        id: String,
        content_sha256: String,
        content_size_bytes: Integer,
        created_at: Time,
        memory_store_id: String,
        memory_version_id: String,
        path: String,
        type: Symbol,
        updated_at: Time,
        content: String | nil
      }
    end
  end

  def test_retrieve_required_params
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).memory_stores.memories.retrieve(
        "mem_011CZkZ9X2dpNyB6YbtxvB6e",
        memory_store_id: "memstore_01Wf3kQ8tZxB2mVr7HcJ4aNd",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::MemoryStores::BetaManagedAgentsMemory
    end

    assert_pattern do
      response => {
        id: String,
        content_sha256: String,
        content_size_bytes: Integer,
        created_at: Time,
        memory_store_id: String,
        memory_version_id: String,
        path: String,
        type: Symbol,
        updated_at: Time,
        content: String | nil
      }
    end
  end

  def test_update_required_params
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).memory_stores.memories.update(
        "mem_011CZkZ9X2dpNyB6YbtxvB6e",
        memory_store_id: "memstore_01Wf3kQ8tZxB2mVr7HcJ4aNd",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::MemoryStores::BetaManagedAgentsMemory
    end

    assert_pattern do
      response => {
        id: String,
        content_sha256: String,
        content_size_bytes: Integer,
        created_at: Time,
        memory_store_id: String,
        memory_version_id: String,
        path: String,
        type: Symbol,
        updated_at: Time,
        content: String | nil
      }
    end
  end

  def test_list
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).memory_stores.memories.list(
        "memstore_01Wf3kQ8tZxB2mVr7HcJ4aNd",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::MemoryStores::BetaManagedAgentsMemoryListItem
    end

    assert_pattern do
      case row
      in Anthropic::Beta::MemoryStores::BetaManagedAgentsMemory
      in Anthropic::Beta::MemoryStores::BetaManagedAgentsMemoryPrefix
      end
    end

    assert_pattern do
      case row
      in {
        type: :memory,
        id: String,
        content_sha256: String,
        content_size_bytes: Integer,
        created_at: Time,
        memory_store_id: String,
        memory_version_id: String,
        path: String,
        updated_at: Time,
        content: String | nil
      }
      in {type: :memory_prefix, path: String}
      end
    end
  end

  def test_delete_required_params
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).memory_stores.memories.delete(
        "mem_011CZkZ9X2dpNyB6YbtxvB6e",
        memory_store_id: "memstore_01Wf3kQ8tZxB2mVr7HcJ4aNd",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::MemoryStores::BetaManagedAgentsDeletedMemory
    end

    assert_pattern do
      response => {
        id: String,
        type: Symbol
      }
    end
  end
end
