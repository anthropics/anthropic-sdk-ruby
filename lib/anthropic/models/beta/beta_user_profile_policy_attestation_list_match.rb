# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaUserProfilePolicyAttestationListMatch < Anthropic::Internal::Type::BaseModel
        # @!attribute eligibility_list_id
        #   ID of the version of the attestation key's eligibility list in which the
        #   platform found the end customer, prefixed `elst_`.
        #
        #   @return [String]
        required :eligibility_list_id, String

        # @!attribute type
        #
        #   @return [Symbol, :list]
        required :type, const: :list

        # @!method initialize(eligibility_list_id:, type: :list)
        #   The platform found the end customer in a version of the attestation key's
        #   eligibility list.
        #
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Beta::BetaUserProfilePolicyAttestationListMatch} for more
        #   details.
        #
        #   @param eligibility_list_id [String] ID of the version of the attestation key's eligibility list in which the platfor
        #
        #   @param type [Symbol, :list]
      end
    end

    BetaUserProfilePolicyAttestationListMatch = Beta::BetaUserProfilePolicyAttestationListMatch
  end
end
