# typed: strong

module Anthropic
  module Models
    BetaUserProfilePolicyAttestationDefinition =
      Beta::BetaUserProfilePolicyAttestationDefinition

    module Beta
      class BetaUserProfilePolicyAttestationDefinition < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaUserProfilePolicyAttestationDefinition,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :type

        # The platform itself applied the definition in the attestation key's policy. Only
        # platforms that Anthropic has approved to apply the definition themselves may use
        # this type. Others use `list`.
        sig { params(type: Symbol).returns(T.attached_class) }
        def self.new(type: :policy)
        end

        sig { override.returns({ type: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
