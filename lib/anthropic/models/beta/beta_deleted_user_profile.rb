# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      # @see Anthropic::Resources::Beta::UserProfiles#delete
      class BetaDeletedUserProfile < Anthropic::Internal::Type::BaseModel
        # @!attribute id
        #   @deprecated Use `user_profile_id` instead; `id` always has the same value.
        #
        #   Identifier of the deleted user profile, prefixed `uprof_`.
        #
        #   @return [String]
        required :id, String

        # @!attribute type
        #   Object type. Always `user_profile_deleted`.
        #
        #   @return [Symbol, :user_profile_deleted]
        required :type, const: :user_profile_deleted

        # @!attribute user_profile_id
        #   Identifier of the deleted user profile, prefixed `uprof_`.
        #
        #   @return [String]
        required :user_profile_id, String

        # @!method initialize(id:, user_profile_id:, type: :user_profile_deleted)
        #   @param id [String] Identifier of the deleted user profile, prefixed `uprof_`.
        #
        #   @param user_profile_id [String] Identifier of the deleted user profile, prefixed `uprof_`.
        #
        #   @param type [Symbol, :user_profile_deleted] Object type. Always `user_profile_deleted`.
      end
    end

    BetaDeletedUserProfile = Beta::BetaDeletedUserProfile
  end
end
