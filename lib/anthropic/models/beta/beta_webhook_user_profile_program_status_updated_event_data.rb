# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaWebhookUserProfileProgramStatusUpdatedEventData < Anthropic::Internal::Type::BaseModel
        # @!attribute id
        #   @deprecated Use the field named for the event's resource instead, such as `session_id` on a
        #   session event.
        #
        #   ID of the resource named by the prefix of `type`.
        #
        #   @return [String]
        required :id, String

        # @!attribute organization_id
        #
        #   @return [String]
        required :organization_id, String

        # @!attribute type
        #
        #   @return [Symbol, :"user_profile.program_status_updated"]
        required :type, const: :"user_profile.program_status_updated"

        # @!attribute user_profile_id
        #   ID of the user profile that triggered the event.
        #
        #   @return [String]
        required :user_profile_id, String

        # @!method initialize(id:, organization_id:, user_profile_id:, type: :"user_profile.program_status_updated")
        #   @param id [String] ID of the resource named by the prefix of `type`.
        #
        #   @param organization_id [String]
        #
        #   @param user_profile_id [String] ID of the user profile that triggered the event.
        #
        #   @param type [Symbol, :"user_profile.program_status_updated"]
      end
    end

    BetaWebhookUserProfileProgramStatusUpdatedEventData =
      Beta::BetaWebhookUserProfileProgramStatusUpdatedEventData
  end
end
