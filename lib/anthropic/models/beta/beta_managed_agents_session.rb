# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      # @see Anthropic::Resources::Beta::Sessions#create
      class BetaManagedAgentsSession < Anthropic::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute agent
        #   Resolved `agent` definition for a `session`. Snapshot of the `agent` at
        #   `session` creation time.
        #
        #   @return [Anthropic::Models::Beta::BetaManagedAgentsSessionAgent]
        required :agent, -> { Anthropic::Beta::BetaManagedAgentsSessionAgent }

        # @!attribute archived_at
        #   When the session was archived. Null if not archived.
        #
        #   @return [Time, nil]
        required :archived_at, Time, nil?: true

        # @!attribute async_tools
        #   Whether the agent can keep working and respond to messages while its tool calls
        #   run.
        #
        #   @return [Anthropic::Models::Beta::BetaManagedAgentsSessionAsyncToolsEnabled, Anthropic::Models::Beta::BetaManagedAgentsSessionAsyncToolsDisabled]
        required :async_tools, union: -> { Anthropic::Beta::BetaManagedAgentsSessionAsyncTools }

        # @!attribute budget
        #   The session's enforced spend ceiling, or null when no budget is set.
        #
        #   @return [Anthropic::Models::Beta::BetaManagedAgentsBudgetLimit, nil]
        required :budget, -> { Anthropic::Beta::BetaManagedAgentsBudgetLimit }, nil?: true

        # @!attribute created_at
        #   A timestamp in RFC 3339 format
        #
        #   @return [Time]
        required :created_at, Time

        # @!attribute environment_id
        #
        #   @return [String]
        required :environment_id, String

        # @!attribute metadata
        #
        #   @return [Hash{Symbol=>String}]
        required :metadata, Anthropic::Internal::Type::HashOf[String]

        # @!attribute outcome_evaluations
        #   Per-outcome evaluation state. One entry per `define_outcome` event sent to the
        #   session.
        #
        #   @return [Array<Anthropic::Models::Beta::BetaManagedAgentsOutcomeEvaluationResource>]
        required :outcome_evaluations,
                 -> {
                   Anthropic::Internal::Type::ArrayOf[
                     Anthropic::Beta::BetaManagedAgentsOutcomeEvaluationResource
                   ]
                 }

        # @!attribute resources
        #
        #   @return [Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsGitHubRepositoryResource, Anthropic::Models::Beta::Sessions::BetaManagedAgentsFileResource, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMemoryStoreResource>]
        required :resources,
                 -> {
                   Anthropic::Internal::Type::ArrayOf[
                     union: Anthropic::Beta::Sessions::BetaManagedAgentsSessionResource
                   ]
                 }

        # @!attribute stats
        #   Timing statistics for the session.
        #
        #   @return [Anthropic::Models::Beta::BetaManagedAgentsSessionStats]
        required :stats, -> { Anthropic::Beta::BetaManagedAgentsSessionStats }

        # @!attribute status
        #
        #   @return [Symbol, Anthropic::Models::Beta::BetaManagedAgentsSession::Status]
        required :status, enum: -> { Anthropic::Beta::BetaManagedAgentsSession::Status }

        # @!attribute title
        #
        #   @return [String, nil]
        required :title, String, nil?: true

        # @!attribute type
        #
        #   @return [Symbol, :session]
        required :type, const: :session

        # @!attribute updated_at
        #   A timestamp in RFC 3339 format
        #
        #   @return [Time]
        required :updated_at, Time

        # @!attribute usage
        #   Cumulative token usage for the session.
        #
        #   @return [Anthropic::Models::Beta::BetaManagedAgentsSessionUsage]
        required :usage, -> { Anthropic::Beta::BetaManagedAgentsSessionUsage }

        # @!attribute vault_ids
        #   Vault IDs attached to the session at creation. Empty when no vaults were
        #   supplied.
        #
        #   @return [Array<String>]
        required :vault_ids, Anthropic::Internal::Type::ArrayOf[String]

        # @!attribute deployment_id
        #   Deployment ID when the session was created from a deployment reference. Null
        #   otherwise.
        #
        #   @return [String, nil]
        optional :deployment_id, String, nil?: true

        # @!method initialize(id:, agent:, archived_at:, async_tools:, budget:, created_at:, environment_id:, metadata:, outcome_evaluations:, resources:, stats:, status:, title:, updated_at:, usage:, vault_ids:, deployment_id: nil, type: :session)
        #   A Managed Agents `session`.
        #
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Beta::BetaManagedAgentsSession} for more details.
        #
        #   @param id [String]
        #
        #   @param agent [Anthropic::Models::Beta::BetaManagedAgentsSessionAgent] Resolved `agent` definition for a `session`. Snapshot of the `agent` at
        #
        #   @param archived_at [Time, nil] When the session was archived. Null if not archived.
        #
        #   @param async_tools [Anthropic::Models::Beta::BetaManagedAgentsSessionAsyncToolsEnabled, Anthropic::Models::Beta::BetaManagedAgentsSessionAsyncToolsDisabled] Whether the agent can keep working and respond to messages while its tool calls
        #
        #   @param budget [Anthropic::Models::Beta::BetaManagedAgentsBudgetLimit, nil] The session's enforced spend ceiling, or null when no budget is set.
        #
        #   @param created_at [Time] A timestamp in RFC 3339 format
        #
        #   @param environment_id [String]
        #
        #   @param metadata [Hash{Symbol=>String}]
        #
        #   @param outcome_evaluations [Array<Anthropic::Models::Beta::BetaManagedAgentsOutcomeEvaluationResource>] Per-outcome evaluation state. One entry per `define_outcome` event sent to the s
        #
        #   @param resources [Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsGitHubRepositoryResource, Anthropic::Models::Beta::Sessions::BetaManagedAgentsFileResource, Anthropic::Models::Beta::Sessions::BetaManagedAgentsMemoryStoreResource>]
        #
        #   @param stats [Anthropic::Models::Beta::BetaManagedAgentsSessionStats] Timing statistics for the session.
        #
        #   @param status [Symbol, Anthropic::Models::Beta::BetaManagedAgentsSession::Status]
        #
        #   @param title [String, nil]
        #
        #   @param updated_at [Time] A timestamp in RFC 3339 format
        #
        #   @param usage [Anthropic::Models::Beta::BetaManagedAgentsSessionUsage] Cumulative token usage for the session.
        #
        #   @param vault_ids [Array<String>] Vault IDs attached to the session at creation. Empty when no vaults were supplie
        #
        #   @param deployment_id [String, nil] Deployment ID when the session was created from a deployment reference. Null oth
        #
        #   @param type [Symbol, :session]

        # @see Anthropic::Models::Beta::BetaManagedAgentsSession#status
        module Status
          extend Anthropic::Internal::Type::Enum

          # Transient error occurred, retrying automatically.
          RESCHEDULING = :rescheduling

          # Agent is actively executing.
          RUNNING = :running

          # Agent is waiting for input, including user messages or tool confirmations. Sessions start in idle.
          IDLE = :idle

          # Session has ended, either due to an error or completion.
          TERMINATED = :terminated

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end

    BetaManagedAgentsSession = Beta::BetaManagedAgentsSession
  end
end
