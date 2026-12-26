# typed: strong

module Anthropic
  module Models
    BetaUserProfilePolicyAttestationListMatch =
      Beta::BetaUserProfilePolicyAttestationListMatch

    module Beta
      class BetaUserProfilePolicyAttestationListMatch < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaUserProfilePolicyAttestationListMatch,
              Anthropic::Internal::AnyHash
            )
          end

        # ID of the version of the attestation key's eligibility list in which the
        # platform found the end customer, prefixed `elst_`.
        sig { returns(String) }
        attr_accessor :eligibility_list_id

        sig { returns(Symbol) }
        attr_accessor :type

        # The platform found the end customer in a version of the attestation key's
        # eligibility list.
        sig do
          params(eligibility_list_id: String, type: Symbol).returns(
            T.attached_class
          )
        end
        def self.new(
          # ID of the version of the attestation key's eligibility list in which the
          # platform found the end customer, prefixed `elst_`.
          eligibility_list_id:,
          type: :list
        )
        end

        sig { override.returns({ eligibility_list_id: String, type: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
