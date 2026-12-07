# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaUserProfilePolicyAttestationDefinition < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, :policy]
        required :type, const: :policy

        # @!method initialize(type: :policy)
        #   The platform itself applied the definition in the attestation key's policy. Only
        #   platforms that Anthropic has approved to apply the definition themselves may use
        #   this type. Others use `list`.
        #
        #   @param type [Symbol, :policy]
      end
    end

    BetaUserProfilePolicyAttestationDefinition = Beta::BetaUserProfilePolicyAttestationDefinition
  end
end
