# frozen_string_literal: true

require_relative "../../test_helper"

class Anthropic::Test::Resources::Beta::VaultsTest < Anthropic::Test::ResourceTest
  def test_create_required_params
    response =
      @anthropic.beta.vaults.create(
        display_name: "Example vault",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaManagedAgentsVault
    end

    assert_pattern do
      response => {
        id: String,
        archived_at: Time | nil,
        created_at: Time,
        display_name: String,
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_retrieve
    response =
      @anthropic.beta.vaults.retrieve(
        "vlt_011CZkZDLs7fYzm1hXNPeRjv",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaManagedAgentsVault
    end

    assert_pattern do
      response => {
        id: String,
        archived_at: Time | nil,
        created_at: Time,
        display_name: String,
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_update
    response =
      @anthropic.beta.vaults.update(
        "vlt_011CZkZDLs7fYzm1hXNPeRjv",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaManagedAgentsVault
    end

    assert_pattern do
      response => {
        id: String,
        archived_at: Time | nil,
        created_at: Time,
        display_name: String,
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_list
    response = @anthropic.beta.vaults.list(request_options: {extra_query: {beta: "true"}})

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::BetaManagedAgentsVault
    end

    assert_pattern do
      row => {
        id: String,
        archived_at: Time | nil,
        created_at: Time,
        display_name: String,
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_delete
    response =
      @anthropic.beta.vaults.delete(
        "vlt_011CZkZDLs7fYzm1hXNPeRjv",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaManagedAgentsDeletedVault
    end

    assert_pattern do
      response => {
        id: String,
        type: Symbol,
        vault_id: String
      }
    end
  end

  def test_archive
    response =
      @anthropic.beta.vaults.archive(
        "vlt_011CZkZDLs7fYzm1hXNPeRjv",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaManagedAgentsVault
    end

    assert_pattern do
      response => {
        id: String,
        archived_at: Time | nil,
        created_at: Time,
        display_name: String,
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        type: Symbol,
        updated_at: Time
      }
    end
  end
end
