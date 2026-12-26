# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      # @deprecated This event is never sent. Use `session.status_terminated` instead.
      class BetaWebhookSessionArchivedEventData < Anthropic::Internal::Type::BaseModel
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
        #   @return [Symbol, :"session.archived"]
        required :type, const: :"session.archived"

        # @!attribute workspace_id
        #
        #   @return [String]
        required :workspace_id, String

        # @!method initialize(id:, organization_id:, session_id:, workspace_id:, type: :"session.archived")
        #   @param id [String] ID of the resource named by the prefix of `type`.
        #
        #   @param organization_id [String]
        #
        #   @param session_id [String] ID of the session that triggered the event.
        #
        #   @param workspace_id [String]
        #
        #   @param type [Symbol, :"session.archived"]
      end
    end

    BetaWebhookSessionArchivedEventData = Beta::BetaWebhookSessionArchivedEventData
  end
end
