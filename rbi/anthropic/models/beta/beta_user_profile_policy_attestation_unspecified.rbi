# typed: strong

module Anthropic
  module Models
    BetaUserProfilePolicyAttestationUnspecified =
      Beta::BetaUserProfilePolicyAttestationUnspecified

    module Beta
      class BetaUserProfilePolicyAttestationUnspecified < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaUserProfilePolicyAttestationUnspecified,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :type

        # The attestation was recorded without saying how it was established.
        sig { params(type: Symbol).returns(T.attached_class) }
        def self.new(type: :unspecified)
        end

        sig { override.returns({ type: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
