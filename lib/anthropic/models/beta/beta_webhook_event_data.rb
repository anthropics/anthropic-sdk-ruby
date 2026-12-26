# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module BetaWebhookEventData
        extend Anthropic::Internal::Type::Union

        discriminator :type

        variant :"session.created", -> { Anthropic::Beta::BetaWebhookSessionCreatedEventData }

        variant :"session.pending", -> { Anthropic::Beta::BetaWebhookSessionPendingEventData }

        variant :"session.running", -> { Anthropic::Beta::BetaWebhookSessionRunningEventData }

        variant :"session.idled", -> { Anthropic::Beta::BetaWebhookSessionIdledEventData }

        variant :"session.requires_action", -> { Anthropic::Beta::BetaWebhookSessionRequiresActionEventData }

        variant :"session.archived", -> { Anthropic::Beta::BetaWebhookSessionArchivedEventData }

        variant :"session.deleted", -> { Anthropic::Beta::BetaWebhookSessionDeletedEventData }

        variant :"session.status_rescheduled",
                -> { Anthropic::Beta::BetaWebhookSessionStatusRescheduledEventData }

        variant :"session.status_run_started",
                -> { Anthropic::Beta::BetaWebhookSessionStatusRunStartedEventData }

        variant :"session.status_idled", -> { Anthropic::Beta::BetaWebhookSessionStatusIdledEventData }

        variant :"session.status_terminated",
                -> { Anthropic::Beta::BetaWebhookSessionStatusTerminatedEventData }

        variant :"session.thread_created", -> { Anthropic::Beta::BetaWebhookSessionThreadCreatedEventData }

        variant :"session.thread_idled", -> { Anthropic::Beta::BetaWebhookSessionThreadIdledEventData }

        variant :"session.thread_terminated",
                -> { Anthropic::Beta::BetaWebhookSessionThreadTerminatedEventData }

        variant :"session.outcome_evaluation_ended",
                -> { Anthropic::Beta::BetaWebhookSessionOutcomeEvaluationEndedEventData }

        variant :"vault.created", -> { Anthropic::Beta::BetaWebhookVaultCreatedEventData }

        variant :"vault.archived", -> { Anthropic::Beta::BetaWebhookVaultArchivedEventData }

        variant :"vault.deleted", -> { Anthropic::Beta::BetaWebhookVaultDeletedEventData }

        variant :"vault_credential.created",
                -> { Anthropic::Beta::BetaWebhookVaultCredentialCreatedEventData }

        variant :"vault_credential.archived",
                -> { Anthropic::Beta::BetaWebhookVaultCredentialArchivedEventData }

        variant :"vault_credential.deleted",
                -> { Anthropic::Beta::BetaWebhookVaultCredentialDeletedEventData }

        variant :"vault_credential.refresh_failed",
                -> { Anthropic::Beta::BetaWebhookVaultCredentialRefreshFailedEventData }

        variant :"session.updated", -> { Anthropic::Beta::BetaWebhookSessionUpdatedEventData }

        variant :"agent.created", -> { Anthropic::Beta::BetaWebhookAgentCreatedEventData }

        variant :"agent.archived", -> { Anthropic::Beta::BetaWebhookAgentArchivedEventData }

        variant :"agent.deleted", -> { Anthropic::Beta::BetaWebhookAgentDeletedEventData }

        variant :"deployment.paused", -> { Anthropic::Beta::BetaWebhookDeploymentPausedEventData }

        variant :"deployment_run.failed", -> { Anthropic::Beta::BetaWebhookDeploymentRunFailedEventData }

        variant :"deployment.created", -> { Anthropic::Beta::BetaWebhookDeploymentCreatedEventData }

        variant :"deployment.updated", -> { Anthropic::Beta::BetaWebhookDeploymentUpdatedEventData }

        variant :"deployment.unpaused", -> { Anthropic::Beta::BetaWebhookDeploymentUnpausedEventData }

        variant :"agent.updated", -> { Anthropic::Beta::BetaWebhookAgentUpdatedEventData }

        variant :"deployment.archived", -> { Anthropic::Beta::BetaWebhookDeploymentArchivedEventData }

        variant :"deployment_run.started", -> { Anthropic::Beta::BetaWebhookDeploymentRunStartedEventData }

        variant :"deployment.deleted", -> { Anthropic::Beta::BetaWebhookDeploymentDeletedEventData }

        variant :"deployment_run.succeeded",
                -> { Anthropic::Beta::BetaWebhookDeploymentRunSucceededEventData }

        variant :"environment.created", -> { Anthropic::Beta::BetaWebhookEnvironmentCreatedEventData }

        variant :"environment.updated", -> { Anthropic::Beta::BetaWebhookEnvironmentUpdatedEventData }

        variant :"environment.archived", -> { Anthropic::Beta::BetaWebhookEnvironmentArchivedEventData }

        variant :"environment.deleted", -> { Anthropic::Beta::BetaWebhookEnvironmentDeletedEventData }

        variant :"memory_store.created", -> { Anthropic::Beta::BetaWebhookMemoryStoreCreatedEventData }

        variant :"memory_store.archived", -> { Anthropic::Beta::BetaWebhookMemoryStoreArchivedEventData }

        variant :"memory_store.deleted", -> { Anthropic::Beta::BetaWebhookMemoryStoreDeletedEventData }

        variant :"session.budget_reached", -> { Anthropic::Beta::BetaWebhookSessionBudgetReachedEventData }

        variant :"user_profile.enforcement_action_opened",
                -> { Anthropic::Beta::BetaWebhookUserProfileEnforcementActionOpenedEventData }

        variant :"user_profile.enforcement_action_resolved",
                -> { Anthropic::Beta::BetaWebhookUserProfileEnforcementActionResolvedEventData }

        variant :"user_profile.program_status_updated",
                -> { Anthropic::Beta::BetaWebhookUserProfileProgramStatusUpdatedEventData }

        variant :"external_key.failed", -> { Anthropic::Beta::BetaWebhookExternalKeyFailedEventData }

        variant :"external_key.recovered", -> { Anthropic::Beta::BetaWebhookExternalKeyRecoveredEventData }

        variant :"external_storage.failed", -> { Anthropic::Beta::BetaWebhookExternalStorageFailedEventData }

        variant :"external_storage.recovered",
                -> { Anthropic::Beta::BetaWebhookExternalStorageRecoveredEventData }

        module Type
          extend Anthropic::Internal::Type::Enum

          SESSION_CREATED = :"session.created"
          SESSION_PENDING = :"session.pending"
          SESSION_RUNNING = :"session.running"
          SESSION_IDLED = :"session.idled"
          SESSION_REQUIRES_ACTION = :"session.requires_action"
          SESSION_ARCHIVED = :"session.archived"
          SESSION_DELETED = :"session.deleted"
          SESSION_STATUS_RESCHEDULED = :"session.status_rescheduled"
          SESSION_STATUS_RUN_STARTED = :"session.status_run_started"
          SESSION_STATUS_IDLED = :"session.status_idled"
          SESSION_STATUS_TERMINATED = :"session.status_terminated"
          SESSION_THREAD_CREATED = :"session.thread_created"
          SESSION_THREAD_IDLED = :"session.thread_idled"
          SESSION_THREAD_TERMINATED = :"session.thread_terminated"
          SESSION_OUTCOME_EVALUATION_ENDED = :"session.outcome_evaluation_ended"
          VAULT_CREATED = :"vault.created"
          VAULT_ARCHIVED = :"vault.archived"
          VAULT_DELETED = :"vault.deleted"
          VAULT_CREDENTIAL_CREATED = :"vault_credential.created"
          VAULT_CREDENTIAL_ARCHIVED = :"vault_credential.archived"
          VAULT_CREDENTIAL_DELETED = :"vault_credential.deleted"
          VAULT_CREDENTIAL_REFRESH_FAILED = :"vault_credential.refresh_failed"
          SESSION_UPDATED = :"session.updated"
          AGENT_CREATED = :"agent.created"
          AGENT_ARCHIVED = :"agent.archived"
          AGENT_DELETED = :"agent.deleted"
          DEPLOYMENT_PAUSED = :"deployment.paused"
          DEPLOYMENT_RUN_FAILED = :"deployment_run.failed"
          DEPLOYMENT_CREATED = :"deployment.created"
          DEPLOYMENT_UPDATED = :"deployment.updated"
          DEPLOYMENT_UNPAUSED = :"deployment.unpaused"
          AGENT_UPDATED = :"agent.updated"
          DEPLOYMENT_ARCHIVED = :"deployment.archived"
          DEPLOYMENT_RUN_STARTED = :"deployment_run.started"
          DEPLOYMENT_DELETED = :"deployment.deleted"
          DEPLOYMENT_RUN_SUCCEEDED = :"deployment_run.succeeded"
          ENVIRONMENT_CREATED = :"environment.created"
          ENVIRONMENT_UPDATED = :"environment.updated"
          ENVIRONMENT_ARCHIVED = :"environment.archived"
          ENVIRONMENT_DELETED = :"environment.deleted"
          MEMORY_STORE_CREATED = :"memory_store.created"
          MEMORY_STORE_ARCHIVED = :"memory_store.archived"
          MEMORY_STORE_DELETED = :"memory_store.deleted"
          SESSION_BUDGET_REACHED = :"session.budget_reached"
          USER_PROFILE_ENFORCEMENT_ACTION_OPENED = :"user_profile.enforcement_action_opened"
          USER_PROFILE_ENFORCEMENT_ACTION_RESOLVED = :"user_profile.enforcement_action_resolved"
          USER_PROFILE_PROGRAM_STATUS_UPDATED = :"user_profile.program_status_updated"
          EXTERNAL_KEY_FAILED = :"external_key.failed"
          EXTERNAL_KEY_RECOVERED = :"external_key.recovered"
          EXTERNAL_STORAGE_FAILED = :"external_storage.failed"
          EXTERNAL_STORAGE_RECOVERED = :"external_storage.recovered"

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @!method self.variants
        #   @return [Array(Anthropic::Models::Beta::BetaWebhookSessionCreatedEventData, Anthropic::Models::Beta::BetaWebhookSessionPendingEventData, Anthropic::Models::Beta::BetaWebhookSessionRunningEventData, Anthropic::Models::Beta::BetaWebhookSessionIdledEventData, Anthropic::Models::Beta::BetaWebhookSessionRequiresActionEventData, Anthropic::Models::Beta::BetaWebhookSessionArchivedEventData, Anthropic::Models::Beta::BetaWebhookSessionDeletedEventData, Anthropic::Models::Beta::BetaWebhookSessionStatusRescheduledEventData, Anthropic::Models::Beta::BetaWebhookSessionStatusRunStartedEventData, Anthropic::Models::Beta::BetaWebhookSessionStatusIdledEventData, Anthropic::Models::Beta::BetaWebhookSessionStatusTerminatedEventData, Anthropic::Models::Beta::BetaWebhookSessionThreadCreatedEventData, Anthropic::Models::Beta::BetaWebhookSessionThreadIdledEventData, Anthropic::Models::Beta::BetaWebhookSessionThreadTerminatedEventData, Anthropic::Models::Beta::BetaWebhookSessionOutcomeEvaluationEndedEventData, Anthropic::Models::Beta::BetaWebhookVaultCreatedEventData, Anthropic::Models::Beta::BetaWebhookVaultArchivedEventData, Anthropic::Models::Beta::BetaWebhookVaultDeletedEventData, Anthropic::Models::Beta::BetaWebhookVaultCredentialCreatedEventData, Anthropic::Models::Beta::BetaWebhookVaultCredentialArchivedEventData, Anthropic::Models::Beta::BetaWebhookVaultCredentialDeletedEventData, Anthropic::Models::Beta::BetaWebhookVaultCredentialRefreshFailedEventData, Anthropic::Models::Beta::BetaWebhookSessionUpdatedEventData, Anthropic::Models::Beta::BetaWebhookAgentCreatedEventData, Anthropic::Models::Beta::BetaWebhookAgentArchivedEventData, Anthropic::Models::Beta::BetaWebhookAgentDeletedEventData, Anthropic::Models::Beta::BetaWebhookDeploymentPausedEventData, Anthropic::Models::Beta::BetaWebhookDeploymentRunFailedEventData, Anthropic::Models::Beta::BetaWebhookDeploymentCreatedEventData, Anthropic::Models::Beta::BetaWebhookDeploymentUpdatedEventData, Anthropic::Models::Beta::BetaWebhookDeploymentUnpausedEventData, Anthropic::Models::Beta::BetaWebhookAgentUpdatedEventData, Anthropic::Models::Beta::BetaWebhookDeploymentArchivedEventData, Anthropic::Models::Beta::BetaWebhookDeploymentRunStartedEventData, Anthropic::Models::Beta::BetaWebhookDeploymentDeletedEventData, Anthropic::Models::Beta::BetaWebhookDeploymentRunSucceededEventData, Anthropic::Models::Beta::BetaWebhookEnvironmentCreatedEventData, Anthropic::Models::Beta::BetaWebhookEnvironmentUpdatedEventData, Anthropic::Models::Beta::BetaWebhookEnvironmentArchivedEventData, Anthropic::Models::Beta::BetaWebhookEnvironmentDeletedEventData, Anthropic::Models::Beta::BetaWebhookMemoryStoreCreatedEventData, Anthropic::Models::Beta::BetaWebhookMemoryStoreArchivedEventData, Anthropic::Models::Beta::BetaWebhookMemoryStoreDeletedEventData, Anthropic::Models::Beta::BetaWebhookSessionBudgetReachedEventData, Anthropic::Models::Beta::BetaWebhookUserProfileEnforcementActionOpenedEventData, Anthropic::Models::Beta::BetaWebhookUserProfileEnforcementActionResolvedEventData, Anthropic::Models::Beta::BetaWebhookUserProfileProgramStatusUpdatedEventData, Anthropic::Models::Beta::BetaWebhookExternalKeyFailedEventData, Anthropic::Models::Beta::BetaWebhookExternalKeyRecoveredEventData, Anthropic::Models::Beta::BetaWebhookExternalStorageFailedEventData, Anthropic::Models::Beta::BetaWebhookExternalStorageRecoveredEventData)]

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::BetaWebhookEventData} for more details.
        #
        # @param type [Symbol, Anthropic::Models::Beta::BetaWebhookEventData::Type, String]
        #
        # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
        #
        #   @option args [String] :id ID of the resource named by the prefix of `type`.
        #
        #   @option args [String] :organization_id
        #
        #   @option args [String] :session_id ID of the session that triggered the event.
        #
        #   @option args [String] :workspace_id
        #
        #   @option args [String] :session_thread_id ID of the session thread this event refers to.
        #
        #   @option args [String] :vault_id ID of the vault that triggered the event.
        #
        #   @option args [String] :vault_credential_id ID of the vault credential that triggered the event.
        #
        #   @option args [String] :agent_id ID of the agent that triggered the event.
        #
        #   @option args [String] :deployment_id ID of the deployment that triggered the event.
        #
        #   @option args [String] :deployment_run_id ID of the deployment run that triggered the event.
        #
        #   @option args [String] :environment_id ID of the environment that triggered the event.
        #
        #   @option args [String] :memory_store_id ID of the memory store that triggered the event.
        #
        #   @option args [String] :enforcement_action_id ID (`enac_...`) of the enforcement action that was opened or resolved.
        #
        #   @option args [String] :user_profile_id ID of the user profile the enforcement action is on.
        #
        #   @option args [String] :external_key_id ID (`ekey_...`) of the external key that stopped working or works again.
        #
        #   @option args [String] :external_storage_id ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check…
        #
        # @raise [ArgumentError]
        # @return [Anthropic::Models::Beta::BetaWebhookSessionCreatedEventData, Anthropic::Models::Beta::BetaWebhookSessionPendingEventData, Anthropic::Models::Beta::BetaWebhookSessionRunningEventData, Anthropic::Models::Beta::BetaWebhookSessionIdledEventData, Anthropic::Models::Beta::BetaWebhookSessionRequiresActionEventData, Anthropic::Models::Beta::BetaWebhookSessionArchivedEventData, Anthropic::Models::Beta::BetaWebhookSessionDeletedEventData, Anthropic::Models::Beta::BetaWebhookSessionStatusRescheduledEventData, Anthropic::Models::Beta::BetaWebhookSessionStatusRunStartedEventData, Anthropic::Models::Beta::BetaWebhookSessionStatusIdledEventData, Anthropic::Models::Beta::BetaWebhookSessionStatusTerminatedEventData, Anthropic::Models::Beta::BetaWebhookSessionThreadCreatedEventData, Anthropic::Models::Beta::BetaWebhookSessionThreadIdledEventData, Anthropic::Models::Beta::BetaWebhookSessionThreadTerminatedEventData, Anthropic::Models::Beta::BetaWebhookSessionOutcomeEvaluationEndedEventData, Anthropic::Models::Beta::BetaWebhookVaultCreatedEventData, Anthropic::Models::Beta::BetaWebhookVaultArchivedEventData, Anthropic::Models::Beta::BetaWebhookVaultDeletedEventData, Anthropic::Models::Beta::BetaWebhookVaultCredentialCreatedEventData, Anthropic::Models::Beta::BetaWebhookVaultCredentialArchivedEventData, Anthropic::Models::Beta::BetaWebhookVaultCredentialDeletedEventData, Anthropic::Models::Beta::BetaWebhookVaultCredentialRefreshFailedEventData, Anthropic::Models::Beta::BetaWebhookSessionUpdatedEventData, Anthropic::Models::Beta::BetaWebhookAgentCreatedEventData, Anthropic::Models::Beta::BetaWebhookAgentArchivedEventData, Anthropic::Models::Beta::BetaWebhookAgentDeletedEventData, Anthropic::Models::Beta::BetaWebhookDeploymentPausedEventData, Anthropic::Models::Beta::BetaWebhookDeploymentRunFailedEventData, Anthropic::Models::Beta::BetaWebhookDeploymentCreatedEventData, Anthropic::Models::Beta::BetaWebhookDeploymentUpdatedEventData, Anthropic::Models::Beta::BetaWebhookDeploymentUnpausedEventData, Anthropic::Models::Beta::BetaWebhookAgentUpdatedEventData, Anthropic::Models::Beta::BetaWebhookDeploymentArchivedEventData, Anthropic::Models::Beta::BetaWebhookDeploymentRunStartedEventData, Anthropic::Models::Beta::BetaWebhookDeploymentDeletedEventData, Anthropic::Models::Beta::BetaWebhookDeploymentRunSucceededEventData, Anthropic::Models::Beta::BetaWebhookEnvironmentCreatedEventData, Anthropic::Models::Beta::BetaWebhookEnvironmentUpdatedEventData, Anthropic::Models::Beta::BetaWebhookEnvironmentArchivedEventData, Anthropic::Models::Beta::BetaWebhookEnvironmentDeletedEventData, Anthropic::Models::Beta::BetaWebhookMemoryStoreCreatedEventData, Anthropic::Models::Beta::BetaWebhookMemoryStoreArchivedEventData, Anthropic::Models::Beta::BetaWebhookMemoryStoreDeletedEventData, Anthropic::Models::Beta::BetaWebhookSessionBudgetReachedEventData, Anthropic::Models::Beta::BetaWebhookUserProfileEnforcementActionOpenedEventData, Anthropic::Models::Beta::BetaWebhookUserProfileEnforcementActionResolvedEventData, Anthropic::Models::Beta::BetaWebhookUserProfileProgramStatusUpdatedEventData, Anthropic::Models::Beta::BetaWebhookExternalKeyFailedEventData, Anthropic::Models::Beta::BetaWebhookExternalKeyRecoveredEventData, Anthropic::Models::Beta::BetaWebhookExternalStorageFailedEventData, Anthropic::Models::Beta::BetaWebhookExternalStorageRecoveredEventData]
        def self.new(type:, **args)
          case type.to_sym
          when :"session.created"
            Anthropic::Beta::BetaWebhookSessionCreatedEventData.new(**args)
          when :"session.pending"
            Anthropic::Beta::BetaWebhookSessionPendingEventData.new(**args)
          when :"session.running"
            Anthropic::Beta::BetaWebhookSessionRunningEventData.new(**args)
          when :"session.idled"
            Anthropic::Beta::BetaWebhookSessionIdledEventData.new(**args)
          when :"session.requires_action"
            Anthropic::Beta::BetaWebhookSessionRequiresActionEventData.new(**args)
          when :"session.archived"
            Anthropic::Beta::BetaWebhookSessionArchivedEventData.new(**args)
          when :"session.deleted"
            Anthropic::Beta::BetaWebhookSessionDeletedEventData.new(**args)
          when :"session.status_rescheduled"
            Anthropic::Beta::BetaWebhookSessionStatusRescheduledEventData.new(**args)
          when :"session.status_run_started"
            Anthropic::Beta::BetaWebhookSessionStatusRunStartedEventData.new(**args)
          when :"session.status_idled"
            Anthropic::Beta::BetaWebhookSessionStatusIdledEventData.new(**args)
          when :"session.status_terminated"
            Anthropic::Beta::BetaWebhookSessionStatusTerminatedEventData.new(**args)
          when :"session.thread_created"
            Anthropic::Beta::BetaWebhookSessionThreadCreatedEventData.new(**args)
          when :"session.thread_idled"
            Anthropic::Beta::BetaWebhookSessionThreadIdledEventData.new(**args)
          when :"session.thread_terminated"
            Anthropic::Beta::BetaWebhookSessionThreadTerminatedEventData.new(**args)
          when :"session.outcome_evaluation_ended"
            Anthropic::Beta::BetaWebhookSessionOutcomeEvaluationEndedEventData.new(**args)
          when :"vault.created"
            Anthropic::Beta::BetaWebhookVaultCreatedEventData.new(**args)
          when :"vault.archived"
            Anthropic::Beta::BetaWebhookVaultArchivedEventData.new(**args)
          when :"vault.deleted"
            Anthropic::Beta::BetaWebhookVaultDeletedEventData.new(**args)
          when :"vault_credential.created"
            Anthropic::Beta::BetaWebhookVaultCredentialCreatedEventData.new(**args)
          when :"vault_credential.archived"
            Anthropic::Beta::BetaWebhookVaultCredentialArchivedEventData.new(**args)
          when :"vault_credential.deleted"
            Anthropic::Beta::BetaWebhookVaultCredentialDeletedEventData.new(**args)
          when :"vault_credential.refresh_failed"
            Anthropic::Beta::BetaWebhookVaultCredentialRefreshFailedEventData.new(**args)
          when :"session.updated"
            Anthropic::Beta::BetaWebhookSessionUpdatedEventData.new(**args)
          when :"agent.created"
            Anthropic::Beta::BetaWebhookAgentCreatedEventData.new(**args)
          when :"agent.archived"
            Anthropic::Beta::BetaWebhookAgentArchivedEventData.new(**args)
          when :"agent.deleted"
            Anthropic::Beta::BetaWebhookAgentDeletedEventData.new(**args)
          when :"deployment.paused"
            Anthropic::Beta::BetaWebhookDeploymentPausedEventData.new(**args)
          when :"deployment_run.failed"
            Anthropic::Beta::BetaWebhookDeploymentRunFailedEventData.new(**args)
          when :"deployment.created"
            Anthropic::Beta::BetaWebhookDeploymentCreatedEventData.new(**args)
          when :"deployment.updated"
            Anthropic::Beta::BetaWebhookDeploymentUpdatedEventData.new(**args)
          when :"deployment.unpaused"
            Anthropic::Beta::BetaWebhookDeploymentUnpausedEventData.new(**args)
          when :"agent.updated"
            Anthropic::Beta::BetaWebhookAgentUpdatedEventData.new(**args)
          when :"deployment.archived"
            Anthropic::Beta::BetaWebhookDeploymentArchivedEventData.new(**args)
          when :"deployment_run.started"
            Anthropic::Beta::BetaWebhookDeploymentRunStartedEventData.new(**args)
          when :"deployment.deleted"
            Anthropic::Beta::BetaWebhookDeploymentDeletedEventData.new(**args)
          when :"deployment_run.succeeded"
            Anthropic::Beta::BetaWebhookDeploymentRunSucceededEventData.new(**args)
          when :"environment.created"
            Anthropic::Beta::BetaWebhookEnvironmentCreatedEventData.new(**args)
          when :"environment.updated"
            Anthropic::Beta::BetaWebhookEnvironmentUpdatedEventData.new(**args)
          when :"environment.archived"
            Anthropic::Beta::BetaWebhookEnvironmentArchivedEventData.new(**args)
          when :"environment.deleted"
            Anthropic::Beta::BetaWebhookEnvironmentDeletedEventData.new(**args)
          when :"memory_store.created"
            Anthropic::Beta::BetaWebhookMemoryStoreCreatedEventData.new(**args)
          when :"memory_store.archived"
            Anthropic::Beta::BetaWebhookMemoryStoreArchivedEventData.new(**args)
          when :"memory_store.deleted"
            Anthropic::Beta::BetaWebhookMemoryStoreDeletedEventData.new(**args)
          when :"session.budget_reached"
            Anthropic::Beta::BetaWebhookSessionBudgetReachedEventData.new(**args)
          when :"user_profile.enforcement_action_opened"
            Anthropic::Beta::BetaWebhookUserProfileEnforcementActionOpenedEventData.new(**args)
          when :"user_profile.enforcement_action_resolved"
            Anthropic::Beta::BetaWebhookUserProfileEnforcementActionResolvedEventData.new(**args)
          when :"user_profile.program_status_updated"
            Anthropic::Beta::BetaWebhookUserProfileProgramStatusUpdatedEventData.new(**args)
          when :"external_key.failed"
            Anthropic::Beta::BetaWebhookExternalKeyFailedEventData.new(**args)
          when :"external_key.recovered"
            Anthropic::Beta::BetaWebhookExternalKeyRecoveredEventData.new(**args)
          when :"external_storage.failed"
            Anthropic::Beta::BetaWebhookExternalStorageFailedEventData.new(**args)
          when :"external_storage.recovered"
            Anthropic::Beta::BetaWebhookExternalStorageRecoveredEventData.new(**args)
          else
            raise ArgumentError, "unknown type: #{type}"
          end
        end
      end
    end

    BetaWebhookEventData = Beta::BetaWebhookEventData
  end
end
