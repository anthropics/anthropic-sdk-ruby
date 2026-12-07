# typed: strong

module Anthropic
  module Models
    BetaUserProfile = Beta::BetaUserProfile

    module Beta
      class BetaUserProfile < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaUserProfile,
              Anthropic::Internal::AnyHash
            )
          end

        # Unique identifier for this user profile, prefixed `uprof_`.
        sig { returns(String) }
        attr_accessor :id

        # How the platform uses the API for this entity: `application` (default) or
        # `passthrough`. Absent under the legacy `user-profiles-2026-03-24` beta header.
        sig do
          returns(Anthropic::Beta::BetaUserProfile::AccessType::TaggedSymbol)
        end
        attr_accessor :access_type

        # When this user profile was created, in RFC 3339 format.
        sig { returns(Time) }
        attr_accessor :created_at

        # The enforcement actions open on this profile; empty when none is open. Absent
        # under the `user-profiles-2026-09-04` and earlier beta headers.
        sig do
          returns(
            T::Array[
              Anthropic::Beta::BetaUserProfileEnforcementAction::Variants
            ]
          )
        end
        attr_accessor :enforcement_actions

        # Anthropic's enforcement status of this profile, from its open enforcement
        # actions and any identity check under review, by the first rule that applies:
        # `banned` while any open action is a `ban`; `pending` while a restriction that an
        # identity check can clear is open, the end user has submitted that check,
        # Anthropic's review of it has not ended, and no open action's `reason` is
        # `account_compromise`; `restricted` while any action is open; `unrestricted`
        # while none is. Absent under the `user-profiles-2026-09-04` and earlier beta
        # headers.
        sig do
          returns(
            Anthropic::Beta::BetaUserProfileEnforcementStatus::TaggedSymbol
          )
        end
        attr_accessor :enforcement_status

        # Details about the entity this profile represents, as the platform states them;
        # not verified by Anthropic. Every field is present, `null` until the platform
        # supplies a value. Absent under the legacy `user-profiles-2026-03-24` and
        # `user-profiles-2026-08-18` beta headers, which serve `reference_id` as the
        # top-level `external_id` and, under `user-profiles-2026-08-18`, `onboarded_at` as
        # `external_user_onboarded_at`.
        sig { returns(Anthropic::Beta::BetaUserProfileExternalUserDetails) }
        attr_reader :external_user_details

        sig do
          params(
            external_user_details:
              Anthropic::Beta::BetaUserProfileExternalUserDetails::OrHash
          ).void
        end
        attr_writer :external_user_details

        # Arbitrary key-value metadata. Maximum 16 pairs, keys up to 64 chars, values up
        # to 512 chars.
        sig { returns(T::Hash[Symbol, String]) }
        attr_accessor :metadata

        # Real-world name of the entity this profile represents (company or individual).
        # For a company the platform resells Claude access to (`access_type`
        # `passthrough`) this is that company's name. `null` until the platform supplies
        # one.
        sig { returns(T.nilable(String)) }
        attr_accessor :name

        # Policy attestations recorded on this profile, keyed by attestation key (for
        # example `efs_edc_20261119`). Each value says how the platform established the
        # attestation. Send the `platform-efs-attestation-2026-11-05` beta header to read
        # these; without that header this can be `{}` whatever the profile holds.
        sig do
          returns(
            T::Hash[
              Symbol,
              Anthropic::Beta::BetaUserProfilePolicyAttestation::Variants
            ]
          )
        end
        attr_accessor :policy_attestations

        # The profile's standing in each Anthropic program, such as the Cyber Verification
        # Program. Present when the request sends no user-profiles beta header; absent
        # under the `user-profiles-2026-09-04` and earlier beta headers, which serve
        # `trust_grants` instead.
        sig { returns(Anthropic::Beta::BetaUserProfilePrograms) }
        attr_reader :programs

        sig do
          params(
            programs: Anthropic::Beta::BetaUserProfilePrograms::OrHash
          ).void
        end
        attr_writer :programs

        # Object type. Always `user_profile`.
        sig { returns(Symbol) }
        attr_accessor :type

        # When this user profile was last modified, in RFC 3339 format. It normally also
        # updates shortly after Anthropic gives the profile an approval or withdraws one.
        # Other changes to the statuses that Anthropic reports do not always update it, so
        # read the status itself rather than watching this timestamp.
        sig { returns(Time) }
        attr_accessor :updated_at

        # A record of an entity that the platform serves through the API, such as an
        # end-user of the platform's product or a company that the platform resells Claude
        # access to.
        #
        # A Messages, Message Batches or token counting request can send a profile's `id`
        # in the `anthropic-user-profile-id` header to attribute the request to that
        # entity.
        sig do
          params(
            id: String,
            access_type: Anthropic::Beta::BetaUserProfile::AccessType::OrSymbol,
            created_at: Time,
            enforcement_actions:
              T::Array[
                T.any(
                  Anthropic::Beta::BetaUserProfileEnforcementActionRestriction::OrHash,
                  Anthropic::Beta::BetaUserProfileEnforcementActionBan::OrHash
                )
              ],
            enforcement_status:
              Anthropic::Beta::BetaUserProfileEnforcementStatus::OrSymbol,
            external_user_details:
              Anthropic::Beta::BetaUserProfileExternalUserDetails::OrHash,
            metadata: T::Hash[Symbol, String],
            name: T.nilable(String),
            policy_attestations:
              T::Hash[
                Symbol,
                T.any(
                  Anthropic::Beta::BetaUserProfilePolicyAttestationListMatch::OrHash,
                  Anthropic::Beta::BetaUserProfilePolicyAttestationDefinition::OrHash,
                  Anthropic::Beta::BetaUserProfilePolicyAttestationUnspecified::OrHash
                )
              ],
            programs: Anthropic::Beta::BetaUserProfilePrograms::OrHash,
            updated_at: Time,
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # Unique identifier for this user profile, prefixed `uprof_`.
          id:,
          # How the platform uses the API for this entity: `application` (default) or
          # `passthrough`. Absent under the legacy `user-profiles-2026-03-24` beta header.
          access_type:,
          # When this user profile was created, in RFC 3339 format.
          created_at:,
          # The enforcement actions open on this profile; empty when none is open. Absent
          # under the `user-profiles-2026-09-04` and earlier beta headers.
          enforcement_actions:,
          # Anthropic's enforcement status of this profile, from its open enforcement
          # actions and any identity check under review, by the first rule that applies:
          # `banned` while any open action is a `ban`; `pending` while a restriction that an
          # identity check can clear is open, the end user has submitted that check,
          # Anthropic's review of it has not ended, and no open action's `reason` is
          # `account_compromise`; `restricted` while any action is open; `unrestricted`
          # while none is. Absent under the `user-profiles-2026-09-04` and earlier beta
          # headers.
          enforcement_status:,
          # Details about the entity this profile represents, as the platform states them;
          # not verified by Anthropic. Every field is present, `null` until the platform
          # supplies a value. Absent under the legacy `user-profiles-2026-03-24` and
          # `user-profiles-2026-08-18` beta headers, which serve `reference_id` as the
          # top-level `external_id` and, under `user-profiles-2026-08-18`, `onboarded_at` as
          # `external_user_onboarded_at`.
          external_user_details:,
          # Arbitrary key-value metadata. Maximum 16 pairs, keys up to 64 chars, values up
          # to 512 chars.
          metadata:,
          # Real-world name of the entity this profile represents (company or individual).
          # For a company the platform resells Claude access to (`access_type`
          # `passthrough`) this is that company's name. `null` until the platform supplies
          # one.
          name:,
          # Policy attestations recorded on this profile, keyed by attestation key (for
          # example `efs_edc_20261119`). Each value says how the platform established the
          # attestation. Send the `platform-efs-attestation-2026-11-05` beta header to read
          # these; without that header this can be `{}` whatever the profile holds.
          policy_attestations:,
          # The profile's standing in each Anthropic program, such as the Cyber Verification
          # Program. Present when the request sends no user-profiles beta header; absent
          # under the `user-profiles-2026-09-04` and earlier beta headers, which serve
          # `trust_grants` instead.
          programs:,
          # When this user profile was last modified, in RFC 3339 format. It normally also
          # updates shortly after Anthropic gives the profile an approval or withdraws one.
          # Other changes to the statuses that Anthropic reports do not always update it, so
          # read the status itself rather than watching this timestamp.
          updated_at:,
          # Object type. Always `user_profile`.
          type: :user_profile
        )
        end

        sig do
          override.returns(
            {
              id: String,
              access_type:
                Anthropic::Beta::BetaUserProfile::AccessType::TaggedSymbol,
              created_at: Time,
              enforcement_actions:
                T::Array[
                  Anthropic::Beta::BetaUserProfileEnforcementAction::Variants
                ],
              enforcement_status:
                Anthropic::Beta::BetaUserProfileEnforcementStatus::TaggedSymbol,
              external_user_details:
                Anthropic::Beta::BetaUserProfileExternalUserDetails,
              metadata: T::Hash[Symbol, String],
              name: T.nilable(String),
              policy_attestations:
                T::Hash[
                  Symbol,
                  Anthropic::Beta::BetaUserProfilePolicyAttestation::Variants
                ],
              programs: Anthropic::Beta::BetaUserProfilePrograms,
              type: Symbol,
              updated_at: Time
            }
          )
        end
        def to_hash
        end

        # How the platform uses the API for this entity: `application` (default) or
        # `passthrough`. Absent under the legacy `user-profiles-2026-03-24` beta header.
        module AccessType
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Anthropic::Beta::BetaUserProfile::AccessType)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # The user profile represents an individual end-user of a product that the platform builds on the API. New profiles get this value by default.
          APPLICATION =
            T.let(
              :application,
              Anthropic::Beta::BetaUserProfile::AccessType::TaggedSymbol
            )

          # The user profile represents a company that the platform resells Claude access to.
          PASSTHROUGH =
            T.let(
              :passthrough,
              Anthropic::Beta::BetaUserProfile::AccessType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::BetaUserProfile::AccessType::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
