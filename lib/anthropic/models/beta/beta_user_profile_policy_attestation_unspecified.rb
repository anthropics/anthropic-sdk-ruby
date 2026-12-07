# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaUserProfilePolicyAttestationUnspecified < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, :unspecified]
        required :type, const: :unspecified

        # @!method initialize(type: :unspecified)
        #   The attestation was recorded without saying how it was established.
        #
        #   @param type [Symbol, :unspecified]
      end
    end

    BetaUserProfilePolicyAttestationUnspecified = Beta::BetaUserProfilePolicyAttestationUnspecified
  end
end
