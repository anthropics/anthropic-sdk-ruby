# typed: strong

module Anthropic
  module Resources
    class Beta
      # Register the end customers that your platform serves, so each request can name
      # who it's for. To get started, see the
      # [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles).
      class UserProfiles
        sig { returns(Anthropic::Resources::Beta::UserProfiles::ActionURLs) }
        attr_reader :action_urls

        sig do
          returns(Anthropic::Resources::Beta::UserProfiles::EligibilityLists)
        end
        attr_reader :eligibility_lists

        sig { returns(Anthropic::Resources::Beta::UserProfiles::Providers) }
        attr_reader :providers

        # Register one of your end customers and get the ID to send on the requests you
        # make for them.
        #
        # See the
        # [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles#create-a-profile-for-each-end-customer)
        # for what to send.
        sig do
          params(
            access_type:
              Anthropic::Beta::UserProfileCreateParams::AccessType::OrSymbol,
            external_user_details:
              Anthropic::Beta::BetaUserProfileExternalUserDetailsParams::OrHash,
            metadata: T::Hash[Symbol, String],
            name: T.nilable(String),
            policy_attestations:
              T::Hash[
                Symbol,
                T.nilable(
                  T.any(
                    Anthropic::Beta::BetaUserProfilePolicyAttestationListMatch::OrHash,
                    Anthropic::Beta::BetaUserProfilePolicyAttestationDefinition::OrHash
                  )
                )
              ],
            betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
            workspace_id: String,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(Anthropic::Beta::BetaUserProfile)
        end
        def create(
          # Body param: How the platform uses the API for this entity. `application`
          # (default): the profile represents an individual end-user of the platform's
          # product. `passthrough`: the profile identifies a company the platform resells
          # Claude access to.
          access_type: nil,
          # Body param: Details about the entity this profile represents, as the platform
          # states them. Every field is optional. Not accepted under the legacy
          # `user-profiles-2026-03-24` and `user-profiles-2026-08-18` beta headers, which
          # take the top-level `external_id` (and, under `user-profiles-2026-08-18`,
          # `external_user_onboarded_at`) instead.
          external_user_details: nil,
          # Body param: Free-form key-value data to attach to this user profile. Maximum 16
          # keys, with keys up to 64 characters and values up to 512 characters. Values must
          # be non-empty strings.
          metadata: nil,
          # Body param: Optional for all profiles. Real-world name of the entity this
          # profile represents (company or individual); for a company the platform resells
          # Claude access to (`access_type` `passthrough`), that company's name where known.
          # Maximum 255 characters.
          name: nil,
          # Body param: Policy attestations to record on the new profile, keyed by
          # attestation key (for example `efs_edc_20261119`). Each value says how the
          # platform established the attestation. A key sent with `null` records nothing.
          # Keys must be attestation keys that Anthropic has published; any other key is
          # rejected. Needs the `platform-efs-attestation-2026-11-05` beta header, and only
          # platforms that Anthropic has approved for this can send it.
          policy_attestations: nil,
          # Header param: Optional header to specify the beta version(s) you want to use.
          betas: nil,
          # Header param: Optional header to select the Workspace for this request. The
          # value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
          #
          # Only needed for credentials that can act on more than one Workspace. A
          # credential that belongs to a specific Workspace may omit it; if sent, it must
          # match that Workspace.
          workspace_id: nil,
          request_options: {}
        )
        end

        # Get a user profile by ID to check the details stored for it.
        #
        # See the
        # [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles)
        # for how to set up and manage profiles.
        sig do
          params(
            user_profile_id: String,
            betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
            workspace_id: String,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(Anthropic::Beta::BetaUserProfile)
        end
        def retrieve(
          # The ID of the user profile to get (`uprof_...`).
          user_profile_id,
          # Optional header to specify the beta version(s) you want to use.
          betas: nil,
          # Optional header to select the Workspace for this request. The value is a
          # Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
          #
          # Only needed for credentials that can act on more than one Workspace. A
          # credential that belongs to a specific Workspace may omit it; if sent, it must
          # match that Workspace.
          workspace_id: nil,
          request_options: {}
        )
        end

        # Change the details of a user profile, leaving the fields that you don't send as
        # they are.
        #
        # See the
        # [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles#update-a-profile)
        # for how each field is updated.
        sig do
          params(
            user_profile_id: String,
            access_type:
              T.nilable(
                Anthropic::Beta::UserProfileUpdateParams::AccessType::OrSymbol
              ),
            external_user_details:
              Anthropic::Beta::BetaUserProfileExternalUserDetailsParams::OrHash,
            metadata: T::Hash[Symbol, String],
            name: T.nilable(String),
            policy_attestations:
              T::Hash[
                Symbol,
                T.nilable(
                  T.any(
                    Anthropic::Beta::BetaUserProfilePolicyAttestationListMatch::OrHash,
                    Anthropic::Beta::BetaUserProfilePolicyAttestationDefinition::OrHash
                  )
                )
              ],
            betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
            workspace_id: String,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(Anthropic::Beta::BetaUserProfile)
        end
        def update(
          # Path param: The ID of the user profile to update (`uprof_...`).
          user_profile_id,
          # Body param: If present, replaces the stored access type. Omit to leave
          # unchanged.
          access_type: nil,
          # Body param: Details about the entity this profile represents, as the platform
          # states them. Each field sent replaces the stored value; omit a field to leave it
          # unchanged. Once set, a value cannot be cleared and `null` is rejected. Not
          # accepted under the legacy `user-profiles-2026-03-24` and
          # `user-profiles-2026-08-18` beta headers.
          external_user_details: nil,
          # Body param: Key-value pairs to merge into the stored metadata. Keys provided
          # overwrite existing values. To remove a key, set its value to an empty string.
          # Keys not provided are left unchanged. Maximum 16 keys, with keys up to 64
          # characters and values up to 512 characters.
          metadata: nil,
          # Body param: If present, replaces the stored name. Omit to leave unchanged.
          # Maximum 255 characters.
          name: nil,
          # Body param: Policy attestations to merge into the stored set, keyed by
          # attestation key (for example `efs_edc_20261119`). Each value says how the
          # platform established the attestation, and replaces the stored value whole. A key
          # sent with `null` is withdrawn. Keys not provided are left unchanged. Keys must
          # be attestation keys that Anthropic has published; any other key is rejected.
          # Needs the `platform-efs-attestation-2026-11-05` beta header, and only platforms
          # that Anthropic has approved for this can send it.
          policy_attestations: nil,
          # Header param: Optional header to specify the beta version(s) you want to use.
          betas: nil,
          # Header param: Optional header to select the Workspace for this request. The
          # value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
          #
          # Only needed for credentials that can act on more than one Workspace. A
          # credential that belongs to a specific Workspace may omit it; if sent, it must
          # match that Workspace.
          workspace_id: nil,
          request_options: {}
        )
        end

        # List the user profiles in your organization, newest first by default.
        #
        # See the
        # [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles)
        # for how to set up and manage profiles.
        sig do
          params(
            enforcement_status:
              T::Array[
                Anthropic::Beta::BetaUserProfileEnforcementStatus::OrSymbol
              ],
            limit: Integer,
            order: Anthropic::Beta::UserProfileListParams::Order::OrSymbol,
            order_by: Anthropic::Beta::UserProfileListParams::OrderBy::OrSymbol,
            page: String,
            betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
            workspace_id: String,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(
            Anthropic::Internal::PageCursor[Anthropic::Beta::BetaUserProfile]
          )
        end
        def list(
          # Query param: Return only the user profiles whose `enforcement_status` is one of
          # these values: `unrestricted`, `pending`, `restricted` or `banned`. Repeat the
          # parameter to match any of several. With it set, a page may hold fewer than
          # `limit` profiles, or none, and still carry a `next_page`: the service examines a
          # bounded number of profiles per request, and only a null `next_page` means the
          # listing is complete. Rejected with `invalid_request_error` under the
          # `user-profiles-2026-09-04` and earlier beta headers. Fails with
          # `overloaded_error` when a profile's enforcement actions cannot be read for the
          # moment.
          enforcement_status: nil,
          # Query param: The maximum number of user profiles to return, from 1 to 100.
          # Defaults to 20.
          limit: nil,
          # Query param: The sort direction, applied to the field that `order_by` selects.
          # Defaults to `desc`.
          order: nil,
          # Query param: The field to sort user profiles by, in the direction that `order`
          # sets. Defaults to `created_at`.
          order_by: nil,
          # Query param: The cursor for the page to return, taken from `next_page` in a
          # previous response.
          #
          # Leave it out to get the first page.
          page: nil,
          # Header param: Optional header to specify the beta version(s) you want to use.
          betas: nil,
          # Header param: Optional header to select the Workspace for this request. The
          # value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
          #
          # Only needed for credentials that can act on more than one Workspace. A
          # credential that belongs to a specific Workspace may omit it; if sent, it must
          # match that Workspace.
          workspace_id: nil,
          request_options: {}
        )
        end

        # Delete a user profile, for example when the end customer closes their account.
        #
        # Stop sending the profile's ID first. See the
        # [User profiles guide](https://platform.claude.com/docs/en/manage-claude/user-profiles#delete-a-profile)
        # for what happens after a delete.
        sig do
          params(
            user_profile_id: String,
            betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
            workspace_id: String,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(Anthropic::Beta::BetaDeletedUserProfile)
        end
        def delete(
          # The ID of the user profile to delete (`uprof_...`).
          user_profile_id,
          # Optional header to specify the beta version(s) you want to use.
          betas: nil,
          # Optional header to select the Workspace for this request. The value is a
          # Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
          #
          # Only needed for credentials that can act on more than one Workspace. A
          # credential that belongs to a specific Workspace may omit it; if sent, it must
          # match that Workspace.
          workspace_id: nil,
          request_options: {}
        )
        end

        # Create a link that sends the profile's end customer to the Verification Portal
        # from Claude Platform on AWS.
        #
        # On the Claude API, create an action URL instead. See
        # [Send an end customer a link to the Verification Portal](https://platform.claude.com/docs/en/manage-claude/user-profiles-verification-portal)
        # for when to create the link and what the end customer sees.
        sig do
          params(
            user_profile_id: String,
            betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
            workspace_id: String,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(Anthropic::Beta::BetaUserProfileEnrollmentURL)
        end
        def create_enrollment_url(
          # The ID of the user profile to create an enrollment URL for (`uprof_...`).
          user_profile_id,
          # Optional header to specify the beta version(s) you want to use.
          betas: nil,
          # Optional header to select the Workspace for this request. The value is a
          # Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
          #
          # Only needed for credentials that can act on more than one Workspace. A
          # credential that belongs to a specific Workspace may omit it; if sent, it must
          # match that Workspace.
          workspace_id: nil,
          request_options: {}
        )
        end

        # @api private
        sig { params(client: Anthropic::Client).returns(T.attached_class) }
        def self.new(client:)
        end
      end
    end
  end
end
