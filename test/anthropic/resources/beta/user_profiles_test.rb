# frozen_string_literal: true

require_relative "../../test_helper"

class Anthropic::Test::Resources::Beta::UserProfilesTest < Anthropic::Test::ResourceTest
  def test_create
    response = @anthropic.beta.user_profiles.create(request_options: {extra_query: {beta: "true"}})

    assert_pattern do
      response => Anthropic::Beta::BetaUserProfile
    end

    assert_pattern do
      response => {
        id: String,
        access_type: Anthropic::Beta::BetaUserProfile::AccessType,
        created_at: Time,
        enforcement_actions: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::BetaUserProfileEnforcementAction
        ]),
        enforcement_status: Anthropic::Beta::BetaUserProfileEnforcementStatus,
        external_user_details: Anthropic::Beta::BetaUserProfileExternalUserDetails,
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        name: String | nil,
        policy_attestations: ^(Anthropic::Internal::Type::HashOf[
          union: Anthropic::Beta::BetaUserProfilePolicyAttestation
        ]),
        programs: Anthropic::Beta::BetaUserProfilePrograms,
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_retrieve
    response =
      @anthropic.beta.user_profiles.retrieve(
        "uprof_011CZkZCu8hGbp5mYRQgUmz9",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaUserProfile
    end

    assert_pattern do
      response => {
        id: String,
        access_type: Anthropic::Beta::BetaUserProfile::AccessType,
        created_at: Time,
        enforcement_actions: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::BetaUserProfileEnforcementAction
        ]),
        enforcement_status: Anthropic::Beta::BetaUserProfileEnforcementStatus,
        external_user_details: Anthropic::Beta::BetaUserProfileExternalUserDetails,
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        name: String | nil,
        policy_attestations: ^(Anthropic::Internal::Type::HashOf[
          union: Anthropic::Beta::BetaUserProfilePolicyAttestation
        ]),
        programs: Anthropic::Beta::BetaUserProfilePrograms,
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_update
    response =
      @anthropic.beta.user_profiles.update(
        "uprof_011CZkZCu8hGbp5mYRQgUmz9",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaUserProfile
    end

    assert_pattern do
      response => {
        id: String,
        access_type: Anthropic::Beta::BetaUserProfile::AccessType,
        created_at: Time,
        enforcement_actions: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::BetaUserProfileEnforcementAction
        ]),
        enforcement_status: Anthropic::Beta::BetaUserProfileEnforcementStatus,
        external_user_details: Anthropic::Beta::BetaUserProfileExternalUserDetails,
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        name: String | nil,
        policy_attestations: ^(Anthropic::Internal::Type::HashOf[
          union: Anthropic::Beta::BetaUserProfilePolicyAttestation
        ]),
        programs: Anthropic::Beta::BetaUserProfilePrograms,
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_list
    response = @anthropic.beta.user_profiles.list(request_options: {extra_query: {beta: "true"}})

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::BetaUserProfile
    end

    assert_pattern do
      row => {
        id: String,
        access_type: Anthropic::Beta::BetaUserProfile::AccessType,
        created_at: Time,
        enforcement_actions: ^(Anthropic::Internal::Type::ArrayOf[
          union: Anthropic::Beta::BetaUserProfileEnforcementAction
        ]),
        enforcement_status: Anthropic::Beta::BetaUserProfileEnforcementStatus,
        external_user_details: Anthropic::Beta::BetaUserProfileExternalUserDetails,
        metadata: ^(Anthropic::Internal::Type::HashOf[String]),
        name: String | nil,
        policy_attestations: ^(Anthropic::Internal::Type::HashOf[
          union: Anthropic::Beta::BetaUserProfilePolicyAttestation
        ]),
        programs: Anthropic::Beta::BetaUserProfilePrograms,
        type: Symbol,
        updated_at: Time
      }
    end
  end

  def test_delete
    response =
      @anthropic.beta.user_profiles.delete(
        "uprof_011CZkZCu8hGbp5mYRQgUmz9",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaDeletedUserProfile
    end

    assert_pattern do
      response => {
        id: String,
        type: Symbol,
        user_profile_id: String
      }
    end
  end

  def test_create_enrollment_url
    response =
      @anthropic.beta.user_profiles.create_enrollment_url(
        "uprof_011CZkZCu8hGbp5mYRQgUmz9",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::BetaUserProfileEnrollmentURL
    end

    assert_pattern do
      response => {
        expires_at: Time,
        type: Symbol,
        url: String
      }
    end
  end
end
