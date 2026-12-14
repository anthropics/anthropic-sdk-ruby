# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaWebhookDeploymentArchivedEventData < Anthropic::Internal::Type::BaseModel
        # @!attribute id
        #   @deprecated Use the field named for the event's resource instead, such as `session_id` on a
        #   session event.
        #
        #   ID of the resource named by the prefix of `type`.
        #
        #   @return [String]
        required :id, String

        # @!attribute deployment_id
        #   ID of the deployment that triggered the event.
        #
        #   @return [String]
        required :deployment_id, String

        # @!attribute organization_id
        #
        #   @return [String]
        required :organization_id, String

        # @!attribute type
        #
        #   @return [Symbol, :"deployment.archived"]
        required :type, const: :"deployment.archived"

        # @!attribute workspace_id
        #
        #   @return [String]
        required :workspace_id, String

        # @!method initialize(id:, deployment_id:, organization_id:, workspace_id:, type: :"deployment.archived")
        #   @param id [String] ID of the resource named by the prefix of `type`.
        #
        #   @param deployment_id [String] ID of the deployment that triggered the event.
        #
        #   @param organization_id [String]
        #
        #   @param workspace_id [String]
        #
        #   @param type [Symbol, :"deployment.archived"]
      end
    end

    BetaWebhookDeploymentArchivedEventData = Beta::BetaWebhookDeploymentArchivedEventData
  end
end
