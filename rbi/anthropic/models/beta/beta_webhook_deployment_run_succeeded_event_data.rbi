# typed: strong

module Anthropic
  module Models
    BetaWebhookDeploymentRunSucceededEventData =
      Beta::BetaWebhookDeploymentRunSucceededEventData

    module Beta
      class BetaWebhookDeploymentRunSucceededEventData < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaWebhookDeploymentRunSucceededEventData,
              Anthropic::Internal::AnyHash
            )
          end

        # @deprecated Use the field named for the event's resource instead, such as `session_id` on a
        # session event.
        #
        # ID of the resource named by the prefix of `type`.
        sig { returns(String) }
        attr_accessor :id

        # ID of the deployment run that triggered the event.
        sig { returns(String) }
        attr_accessor :deployment_run_id

        sig { returns(String) }
        attr_accessor :organization_id

        sig { returns(Symbol) }
        attr_accessor :type

        sig { returns(String) }
        attr_accessor :workspace_id

        sig do
          params(
            id: String,
            deployment_run_id: String,
            organization_id: String,
            workspace_id: String,
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # ID of the resource named by the prefix of `type`.
          id:,
          # ID of the deployment run that triggered the event.
          deployment_run_id:,
          organization_id:,
          workspace_id:,
          type: :"deployment_run.succeeded"
        )
        end

        sig do
          override.returns(
            {
              id: String,
              deployment_run_id: String,
              organization_id: String,
              type: Symbol,
              workspace_id: String
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
