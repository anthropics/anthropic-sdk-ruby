# frozen_string_literal: true

require_relative "../../test_helper"

class Anthropic::Test::Resources::Organization::ExternalKeysTest < Anthropic::Test::ResourceTest
  def test_create_required_params
    response =
      @anthropic.organization.external_keys.create(
        provider_config: {
          kms_arn: "arn:aws:kms:us-east-1:111122223333:key/abcd1234-5678-90ab-cdef-000011112222",
          type: :aws
        }
      )

    assert_pattern do
      response => Anthropic::Organization::ExternalKey
    end

    assert_pattern do
      response => {
        id: String,
        attachment: Anthropic::Organization::ExternalKey::Attachment,
        created_at: Time,
        display_name: String | nil,
        geo: String,
        provider_config: Anthropic::Organization::ExternalKey::ProviderConfig,
        type: Symbol,
        updated_at: Time,
        user_profile_id: String | nil
      }
    end
  end

  def test_retrieve
    response = @anthropic.organization.external_keys.retrieve("external_key_id")

    assert_pattern do
      response => Anthropic::Organization::ExternalKey
    end

    assert_pattern do
      response => {
        id: String,
        attachment: Anthropic::Organization::ExternalKey::Attachment,
        created_at: Time,
        display_name: String | nil,
        geo: String,
        provider_config: Anthropic::Organization::ExternalKey::ProviderConfig,
        type: Symbol,
        updated_at: Time,
        user_profile_id: String | nil
      }
    end
  end

  def test_update
    response = @anthropic.organization.external_keys.update("external_key_id")

    assert_pattern do
      response => Anthropic::Organization::ExternalKey
    end

    assert_pattern do
      response => {
        id: String,
        attachment: Anthropic::Organization::ExternalKey::Attachment,
        created_at: Time,
        display_name: String | nil,
        geo: String,
        provider_config: Anthropic::Organization::ExternalKey::ProviderConfig,
        type: Symbol,
        updated_at: Time,
        user_profile_id: String | nil
      }
    end
  end

  def test_list
    response = @anthropic.organization.external_keys.list

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Organization::ExternalKey
    end

    assert_pattern do
      row => {
        id: String,
        attachment: Anthropic::Organization::ExternalKey::Attachment,
        created_at: Time,
        display_name: String | nil,
        geo: String,
        provider_config: Anthropic::Organization::ExternalKey::ProviderConfig,
        type: Symbol,
        updated_at: Time,
        user_profile_id: String | nil
      }
    end
  end

  def test_delete
    response = @anthropic.organization.external_keys.delete("external_key_id")

    assert_pattern do
      response => Anthropic::Models::Organization::ExternalKeyDeleteResponse
    end

    assert_pattern do
      response => {
        id: String,
        external_key_id: String,
        type: Symbol
      }
    end
  end

  def test_validate
    response = @anthropic.organization.external_keys.validate("external_key_id")

    assert_pattern do
      response => Anthropic::Models::Organization::ExternalKeyValidateResponse
    end

    assert_pattern do
      response => {
        error: String | nil,
        status: Anthropic::Models::Organization::ExternalKeyValidateResponse::Status,
        type: Symbol
      }
    end
  end
end
