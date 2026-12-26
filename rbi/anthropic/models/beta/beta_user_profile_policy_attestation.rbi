# typed: strong

module Anthropic
  module Models
    BetaUserProfilePolicyAttestation = Beta::BetaUserProfilePolicyAttestation

    module Beta
      # A recorded policy attestation and how the platform established it, discriminated
      # by `type`: `list`, `policy` or `unspecified`. Treat a `type` you do not
      # recognize as `unspecified`; more may be added.
      module BetaUserProfilePolicyAttestation
        extend Anthropic::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaUserProfilePolicyAttestationListMatch,
              Anthropic::Beta::BetaUserProfilePolicyAttestationDefinition,
              Anthropic::Beta::BetaUserProfilePolicyAttestationUnspecified
            )
          end

        module Type
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Anthropic::Beta::BetaUserProfilePolicyAttestation::Type
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          LIST =
            T.let(
              :list,
              Anthropic::Beta::BetaUserProfilePolicyAttestation::Type::TaggedSymbol
            )
          POLICY =
            T.let(
              :policy,
              Anthropic::Beta::BetaUserProfilePolicyAttestation::Type::TaggedSymbol
            )
          UNSPECIFIED =
            T.let(
              :unspecified,
              Anthropic::Beta::BetaUserProfilePolicyAttestation::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::BetaUserProfilePolicyAttestation::Type::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        sig do
          override.returns(
            T::Array[
              Anthropic::Beta::BetaUserProfilePolicyAttestation::Variants
            ]
          )
        end
        def self.variants
        end

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        sig do
          params(
            type:
              Anthropic::Beta::BetaUserProfilePolicyAttestation::Type::OrSymbol,
            eligibility_list_id: String
          ).returns(Anthropic::Beta::BetaUserProfilePolicyAttestation::Variants)
        end
        def self.new(
          type:,
          # ID of the version of the attestation key's eligibility list in which the
          # platform found the end customer, prefixed `elst_`.
          eligibility_list_id: nil
        )
        end
      end
    end
  end
end
