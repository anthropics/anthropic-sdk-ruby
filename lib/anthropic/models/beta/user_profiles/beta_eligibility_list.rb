# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module UserProfiles
        # @see Anthropic::Resources::Beta::UserProfiles::EligibilityLists#retrieve
        class BetaEligibilityList < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   Unique identifier for this version, prefixed `elst_`. Each version of a list has
          #   a new one.
          #
          #   @return [String]
          required :id, String

          # @!attribute created_at
          #   When Anthropic published this version, in RFC 3339 format.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute file
          #   The length and hash of this version's file, for checking a downloaded copy.
          #
          #   @return [Anthropic::Models::Beta::UserProfiles::BetaEligibilityListFile]
          required :file, -> { Anthropic::Beta::UserProfiles::BetaEligibilityListFile }

          # @!attribute policy
          #   The policy attestation key that names this version's list.
          #
          #   @return [String]
          required :policy, String

          # @!attribute type
          #   Object type. Always `eligibility_list`.
          #
          #   @return [Symbol, :eligibility_list]
          required :type, const: :eligibility_list

          # @!method initialize(id:, created_at:, file:, policy:, type: :eligibility_list)
          #   One version of an eligibility list: the organizations that Anthropic has
          #   determined meet the definition in one of its policies. Each version is complete,
          #   is one file, and never changes.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::UserProfiles::BetaEligibilityList} for more details.
          #
          #   @param id [String] Unique identifier for this version, prefixed `elst_`. Each version of a list has
          #
          #   @param created_at [Time] When Anthropic published this version, in RFC 3339 format.
          #
          #   @param file [Anthropic::Models::Beta::UserProfiles::BetaEligibilityListFile] The length and hash of this version's file, for checking a downloaded copy.
          #
          #   @param policy [String] The policy attestation key that names this version's list.
          #
          #   @param type [Symbol, :eligibility_list] Object type. Always `eligibility_list`.
        end
      end
    end
  end
end
