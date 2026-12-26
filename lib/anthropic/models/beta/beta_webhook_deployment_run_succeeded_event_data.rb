# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaWebhookDeploymentRunSucceededEventData < Anthropic::Internal::Type::BaseModel
        # @!attribute id
        #   @deprecated Use the field named for the event's resource instead, such as `session_id` on a
        #   session event.
        #
        #   ID of the resource named by the prefix of `type`.
        #
        #   @return [String]
        required :id, String

        # @!attribute deployment_run_id
        #   ID of the deployment run that triggered the event.
        #
        #   @return [String]
        required :deployment_run_id, String

        # @!attribute organization_id
        #
        #   @return [String]
        required :organization_id, String

        # @!attribute type
        #
        #   @return [Symbol, :"deployment_run.succeeded"]
        required :type, const: :"deployment_run.succeeded"

        # @!attribute workspace_id
        #
        #   @return [String]
        required :workspace_id, String

        # @!method initialize(id:, deployment_run_id:, organization_id:, workspace_id:, type: :"deployment_run.succeeded")
        #   @param id [String] ID of the resource named by the prefix of `type`.
        #
        #   @param deployment_run_id [String] ID of the deployment run that triggered the event.
        #
        #   @param organization_id [String]
        #
        #   @param workspace_id [String]
        #
        #   @param type [Symbol, :"deployment_run.succeeded"]
      end
    end

    BetaWebhookDeploymentRunSucceededEventData = Beta::BetaWebhookDeploymentRunSucceededEventData
  end
end
