# frozen_string_literal: true

require_relative "../../../../test_helper"

class Anthropic::Test::Resources::Beta::Bedrock::MemoryStores::MemoryVersionsTest < Anthropic::Test::ResourceTest
  def test_retrieve_required_params
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).memory_stores.memory_versions.retrieve(
        "memver_011CZkZBJq5dWxk9fVLNcPht",
        memory_store_id: "memstore_01Wf3kQ8tZxB2mVr7HcJ4aNd",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryVersion
    end

    assert_pattern do
      response => {
        id: String,
        content: String | nil,
        content_sha256: String | nil,
        content_size_bytes: Integer | nil,
        created_at: Time,
        created_by: Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryActor,
        memory_id: String,
        memory_store_id: String,
        operation: Anthropic::Beta::MemoryStores::BetaManagedAgentsMemoryVersionOperation,
        path: String | nil,
        redacted_at: Time | nil,
        redacted_by: Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity | nil,
        type: Symbol
      }
    end
  end

  def test_list
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).memory_stores.memory_versions.list(
        "memstore_01Wf3kQ8tZxB2mVr7HcJ4aNd",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryVersion
    end

    assert_pattern do
      row => {
        id: String,
        content: String | nil,
        content_sha256: String | nil,
        content_size_bytes: Integer | nil,
        created_at: Time,
        created_by: Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryActor,
        memory_id: String,
        memory_store_id: String,
        operation: Anthropic::Beta::MemoryStores::BetaManagedAgentsMemoryVersionOperation,
        path: String | nil,
        redacted_at: Time | nil,
        redacted_by: Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity | nil,
        type: Symbol
      }
    end
  end

  def test_redact_required_params
    response =
      Anthropic::Resources::Beta::Bedrock.new(client: @anthropic).memory_stores.memory_versions.redact(
        "memver_011CZkZBJq5dWxk9fVLNcPht",
        memory_store_id: "memstore_01Wf3kQ8tZxB2mVr7HcJ4aNd",
        request_options: {extra_query: {beta: "true", bedrock: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryVersion
    end

    assert_pattern do
      response => {
        id: String,
        content: String | nil,
        content_sha256: String | nil,
        content_size_bytes: Integer | nil,
        created_at: Time,
        created_by: Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryActor,
        memory_id: String,
        memory_store_id: String,
        operation: Anthropic::Beta::MemoryStores::BetaManagedAgentsMemoryVersionOperation,
        path: String | nil,
        redacted_at: Time | nil,
        redacted_by: Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity | nil,
        type: Symbol
      }
    end
  end
end
