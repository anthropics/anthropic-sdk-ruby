# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaWebhookSessionThreadTerminatedEventData < Anthropic::Internal::Type::BaseModel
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

        # @!attribute session_thread_id
        #   ID of the session thread this event refers to.
        #
        #   @return [String]
        required :session_thread_id, String

        # @!attribute type
        #
        #   @return [Symbol, :"session.thread_terminated"]
        required :type, const: :"session.thread_terminated"

        # @!attribute workspace_id
        #
        #   @return [String]
        required :workspace_id, String

        # @!method initialize(id:, organization_id:, session_id:, session_thread_id:, workspace_id:, type: :"session.thread_terminated")
        #   @param id [String] ID of the resource named by the prefix of `type`.
        #
        #   @param organization_id [String]
        #
        #   @param session_id [String] ID of the session that triggered the event.
        #
        #   @param session_thread_id [String] ID of the session thread this event refers to.
        #
        #   @param workspace_id [String]
        #
        #   @param type [Symbol, :"session.thread_terminated"]
      end
    end

    BetaWebhookSessionThreadTerminatedEventData = Beta::BetaWebhookSessionThreadTerminatedEventData
  end
end
