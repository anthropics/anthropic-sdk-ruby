# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaWebhookAgentArchivedEventData < Anthropic::Internal::Type::BaseModel
        # @!attribute id
        #   @deprecated Use the field named for the event's resource instead, such as `session_id` on a
        #   session event.
        #
        #   ID of the resource named by the prefix of `type`.
        #
        #   @return [String]
        required :id, String

        # @!attribute agent_id
        #   ID of the agent that triggered the event.
        #
        #   @return [String]
        required :agent_id, String

        # @!attribute organization_id
        #
        #   @return [String]
        required :organization_id, String

        # @!attribute type
        #
        #   @return [Symbol, :"agent.archived"]
        required :type, const: :"agent.archived"

        # @!attribute workspace_id
        #
        #   @return [String]
        required :workspace_id, String

        # @!method initialize(id:, agent_id:, organization_id:, workspace_id:, type: :"agent.archived")
        #   @param id [String] ID of the resource named by the prefix of `type`.
        #
        #   @param agent_id [String] ID of the agent that triggered the event.
        #
        #   @param organization_id [String]
        #
        #   @param workspace_id [String]
        #
        #   @param type [Symbol, :"agent.archived"]
      end
    end

    BetaWebhookAgentArchivedEventData = Beta::BetaWebhookAgentArchivedEventData
  end
end
