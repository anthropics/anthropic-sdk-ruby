# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaWebhookSessionRequiresActionEventData < Anthropic::Internal::Type::BaseModel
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

        # @!attribute session_id
        #   ID of the session that triggered the event.
        #
        #   @return [String]
        required :session_id, String

        # @!attribute type
        #
        #   @return [Symbol, :"session.requires_action"]
        required :type, const: :"session.requires_action"

        # @!attribute workspace_id
        #
        #   @return [String]
        required :workspace_id, String

        # @!method initialize(id:, organization_id:, session_id:, workspace_id:, type: :"session.requires_action")
        #   @param id [String] ID of the resource named by the prefix of `type`.
        #
        #   @param organization_id [String]
        #
        #   @param session_id [String] ID of the session that triggered the event.
        #
        #   @param workspace_id [String]
        #
        #   @param type [Symbol, :"session.requires_action"]
      end
    end

    BetaWebhookSessionRequiresActionEventData = Beta::BetaWebhookSessionRequiresActionEventData
  end
end
