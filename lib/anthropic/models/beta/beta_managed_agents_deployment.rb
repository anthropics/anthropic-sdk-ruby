# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      # @see Anthropic::Resources::Beta::Deployments#create
      class BetaManagedAgentsDeployment < Anthropic::Internal::Type::BaseModel
        # @!attribute id
        #   Unique identifier for this deployment.
        #
        #   @return [String]
        required :id, String

        # @!attribute agent
        #   Reference to the agent this deployment runs, resolved to a concrete version.
        #
        #   @return [Anthropic::Models::Beta::BetaManagedAgentsAgentReference]
        required :agent, -> { Anthropic::Beta::BetaManagedAgentsAgentReference }

        # @!attribute archived_at
        #   Time the deployment was archived. Null if not archived.
        #
        #   @return [Time, nil]
        required :archived_at, Time, nil?: true

        # @!attribute async_tools
        #   Whether the agent can keep working and respond to messages while its tool calls
        #   run. Applies to each session created from this deployment.
        #
        #   @return [Anthropic::Models::Beta::BetaManagedAgentsSessionAsyncToolsEnabled, Anthropic::Models::Beta::BetaManagedAgentsSessionAsyncToolsDisabled]
        required :async_tools, union: -> { Anthropic::Beta::BetaManagedAgentsSessionAsyncTools }

        # @!attribute created_at
        #   Time the deployment was created.
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute description
        #   Description of what the deployment does.
        #
        #   @return [String, nil]
        required :description, String, nil?: true

        # @!attribute environment_id
        #   ID of the `environment` where sessions run.
        #
        #   @return [String]
        required :environment_id, String

        # @!attribute initial_events
        #   Events sent to each session immediately after creation.
        #
        #   @return [Array<Anthropic::Models::Beta::BetaManagedAgentsDeploymentUserMessageEvent, Anthropic::Models::Beta::BetaManagedAgentsDeploymentUserDefineOutcomeEvent, Anthropic::Models::Beta::BetaManagedAgentsDeploymentSystemMessageEvent>]
        required :initial_events,
                 -> {
                   Anthropic::Internal::Type::ArrayOf[
                     union: Anthropic::Beta::BetaManagedAgentsDeploymentInitialEvent
                   ]
                 }

        # @!attribute metadata
        #   Arbitrary key-value metadata. Maximum 16 pairs.
        #
        #   @return [Hash{Symbol=>String}]
        required :metadata, Anthropic::Internal::Type::HashOf[String]

        # @!attribute name
        #   Human-readable name.
        #
        #   @return [String]
        required :name, String

        # @!attribute paused_reason
        #   Why the deployment is `paused`. Non-null exactly when `status` is `paused`; null
        #   otherwise.
        #
        #   @return [Anthropic::Models::Beta::BetaManagedAgentsManualDeploymentPausedReason, Anthropic::Models::Beta::BetaManagedAgentsErrorDeploymentPausedReason, nil]
        required :paused_reason,
                 union: -> { Anthropic::Beta::BetaManagedAgentsDeploymentPausedReason },
                 nil?: true

        # @!attribute resources
        #   Resources attached to sessions created from this deployment. Echoes the input
        #   minus write-only credentials.
        #
        #   @return [Array<Anthropic::Models::Beta::BetaManagedAgentsGitHubRepositoryResourceConfig, Anthropic::Models::Beta::BetaManagedAgentsFileResourceConfig, Anthropic::Models::Beta::BetaManagedAgentsMemoryStoreResourceConfig>]
        required :resources,
                 -> {
                   Anthropic::Internal::Type::ArrayOf[
                     union: Anthropic::Beta::BetaManagedAgentsSessionResourceConfig
                   ]
                 }

        # @!attribute schedule
        #   Recurring cron schedule. Presence enables scheduled execution; null means
        #   manual-only. Includes computed timestamps (next fire times, last run) on the
        #   cron variant.
        #
        #   @return [Anthropic::Models::Beta::BetaManagedAgentsSchedule, nil]
        required :schedule, -> { Anthropic::Beta::BetaManagedAgentsSchedule }, nil?: true

        # @!attribute status
        #   Computed status of the deployment: `active` or `paused`. Archived deployments
        #   report `active` with `archived_at` set.
        #
        #   @return [Symbol, Anthropic::Models::Beta::BetaManagedAgentsDeploymentStatus]
        required :status, enum: -> { Anthropic::Beta::BetaManagedAgentsDeploymentStatus }

        # @!attribute type
        #
        #   @return [Symbol, :deployment]
        required :type, const: :deployment

        # @!attribute updated_at
        #   Time the deployment was last updated.
        #
        #   @return [Time]
        required :updated_at, Time

        # @!attribute vault_ids
        #   Vault IDs supplying stored credentials for sessions created from this
        #   deployment.
        #
        #   @return [Array<String>]
        required :vault_ids, Anthropic::Internal::Type::ArrayOf[String]

        # @!attribute budget
        #   Spend ceiling stamped onto each session created from this deployment. Absent
        #   when no budget is set.
        #
        #   @return [Anthropic::Models::Beta::BetaManagedAgentsBudgetLimit, nil]
        optional :budget, -> { Anthropic::Beta::BetaManagedAgentsBudgetLimit }, nil?: true

        # @!method initialize(id:, agent:, archived_at:, async_tools:, created_at:, description:, environment_id:, initial_events:, metadata:, name:, paused_reason:, resources:, schedule:, status:, updated_at:, vault_ids:, budget: nil, type: :deployment)
        #   A deployment is a configured instance of an agent — it binds the agent to
        #   everything needed to run it autonomously: an environment, credentials, initial
        #   events, and an optional schedule.
        #
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Beta::BetaManagedAgentsDeployment} for more details.
        #
        #   @param id [String] Unique identifier for this deployment.
        #
        #   @param agent [Anthropic::Models::Beta::BetaManagedAgentsAgentReference] Reference to the agent this deployment runs, resolved to a concrete version.
        #
        #   @param archived_at [Time, nil] Time the deployment was archived. Null if not archived.
        #
        #   @param async_tools [Anthropic::Models::Beta::BetaManagedAgentsSessionAsyncToolsEnabled, Anthropic::Models::Beta::BetaManagedAgentsSessionAsyncToolsDisabled] Whether the agent can keep working and respond to messages while its tool calls
        #
        #   @param created_at [Time] Time the deployment was created.
        #
        #   @param description [String, nil] Description of what the deployment does.
        #
        #   @param environment_id [String] ID of the `environment` where sessions run.
        #
        #   @param initial_events [Array<Anthropic::Models::Beta::BetaManagedAgentsDeploymentUserMessageEvent, Anthropic::Models::Beta::BetaManagedAgentsDeploymentUserDefineOutcomeEvent, Anthropic::Models::Beta::BetaManagedAgentsDeploymentSystemMessageEvent>] Events sent to each session immediately after creation.
        #
        #   @param metadata [Hash{Symbol=>String}] Arbitrary key-value metadata. Maximum 16 pairs.
        #
        #   @param name [String] Human-readable name.
        #
        #   @param paused_reason [Anthropic::Models::Beta::BetaManagedAgentsManualDeploymentPausedReason, Anthropic::Models::Beta::BetaManagedAgentsErrorDeploymentPausedReason, nil] Why the deployment is `paused`. Non-null exactly when `status` is `paused`; null
        #
        #   @param resources [Array<Anthropic::Models::Beta::BetaManagedAgentsGitHubRepositoryResourceConfig, Anthropic::Models::Beta::BetaManagedAgentsFileResourceConfig, Anthropic::Models::Beta::BetaManagedAgentsMemoryStoreResourceConfig>] Resources attached to sessions created from this deployment. Echoes the input mi
        #
        #   @param schedule [Anthropic::Models::Beta::BetaManagedAgentsSchedule, nil] Recurring cron schedule. Presence enables scheduled execution; null means manual
        #
        #   @param status [Symbol, Anthropic::Models::Beta::BetaManagedAgentsDeploymentStatus] Computed status of the deployment: `active` or `paused`. Archived deployments re
        #
        #   @param updated_at [Time] Time the deployment was last updated.
        #
        #   @param vault_ids [Array<String>] Vault IDs supplying stored credentials for sessions created from this deployment
        #
        #   @param budget [Anthropic::Models::Beta::BetaManagedAgentsBudgetLimit, nil] Spend ceiling stamped onto each session created from this deployment. Absent whe
        #
        #   @param type [Symbol, :deployment]
      end
    end

    BetaManagedAgentsDeployment = Beta::BetaManagedAgentsDeployment
  end
end
