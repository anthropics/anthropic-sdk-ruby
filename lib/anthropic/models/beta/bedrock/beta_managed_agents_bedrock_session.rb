# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        # @see Anthropic::Resources::Beta::Bedrock::BedrockSessions#create
        class BetaManagedAgentsBedrockSession < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   Unique identifier of the session.
          #
          #   @return [String]
          required :id, String

          # @!attribute agent
          #   The session's copy of its agent.
          #
          #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgent]
          required :agent, -> { Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgent }

          # @!attribute archived_at
          #   When the session was archived. Null if not archived.
          #
          #   @return [Time, nil]
          required :archived_at, Time, nil?: true

          # @!attribute budget
          #   The session's enforced spend ceiling, or null when no budget is set. The field
          #   can also be absent: read that as no budget.
          #
          #   @return [Anthropic::Models::Beta::BetaManagedAgentsBudgetLimit, nil]
          required :budget, -> { Anthropic::Beta::BetaManagedAgentsBudgetLimit }, nil?: true

          # @!attribute created_at
          #   When the session was created.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute created_by
          #   The caller that created the session. Null when no creator was recorded.
          #
          #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil]
          required :created_by,
                   union: -> { Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity },
                   nil?: true

          # @!attribute environment_id
          #   ARN of the sandbox where the session's built-in tools run.
          #
          #   @return [String]
          required :environment_id, String

          # @!attribute metadata
          #   Arbitrary key-value metadata.
          #
          #   @return [Hash{Symbol=>String}]
          required :metadata, Anthropic::Internal::Type::HashOf[String]

          # @!attribute outcome_evaluations
          #   Per-outcome evaluation state. Amazon Bedrock does not support outcomes, so the
          #   list is empty unless the session already holds one.
          #
          #   @return [Array<Anthropic::Models::Beta::BetaManagedAgentsOutcomeEvaluationResource>]
          required :outcome_evaluations,
                   -> {
                     Anthropic::Internal::Type::ArrayOf[
                       Anthropic::Beta::BetaManagedAgentsOutcomeEvaluationResource
                     ]
                   }

          # @!attribute resource_arn
          #   ARN of the session itself, not of an IAM role. It never changes. Null for a
          #   session that was created without one.
          #
          #   @return [String, nil]
          required :resource_arn, String, nil?: true

          # @!attribute resources
          #   Resources of the session's sandbox. They cannot be changed after the session is
          #   created.
          #
          #   @return [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreResource, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountResource, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3ObjectResource, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathResource>]
          required :resources,
                   -> {
                     Anthropic::Internal::Type::ArrayOf[
                       union: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResource
                     ]
                   }

          # @!attribute stats
          #   Timing statistics for the session.
          #
          #   @return [Anthropic::Models::Beta::BetaManagedAgentsSessionStats]
          required :stats, -> { Anthropic::Beta::BetaManagedAgentsSessionStats }

          # @!attribute status
          #   Current status of the session.
          #
          #   @return [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSession::Status]
          required :status, enum: -> { Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSession::Status }

          # @!attribute title
          #   Human-readable session title. Null until set.
          #
          #   @return [String, nil]
          required :title, String, nil?: true

          # @!attribute type
          #
          #   @return [Symbol, :session]
          required :type, const: :session

          # @!attribute updated_at
          #   When the session was last updated.
          #
          #   @return [Time]
          required :updated_at, Time

          # @!attribute usage
          #   Cumulative token usage for the session.
          #
          #   @return [Anthropic::Models::Beta::BetaManagedAgentsSessionUsage]
          required :usage, -> { Anthropic::Beta::BetaManagedAgentsSessionUsage }

          # @!attribute working_directory
          #   Absolute path in the sandbox where the session's built-in tools start.
          #
          #   @return [String]
          required :working_directory, String

          # @!attribute execution_identity
          #   The IAM role that the session runs as, as an object:
          #   `{"type": "aws_role", "role_arn": "<role ARN>"}`. The role is set when the
          #   session is created and does not change. It is not the execution role of the
          #   sandbox that `environment_id` names. This field is null only for a session that
          #   was stored with no role, which no request can create.
          #
          #   @return [Anthropic::Models::Beta::BetaManagedAgentsAWSRoleExecutionIdentity, nil]
          optional :execution_identity,
                   -> { Anthropic::Beta::BetaManagedAgentsAWSRoleExecutionIdentity },
                   nil?: true

          # @!method initialize(id:, agent:, archived_at:, budget:, created_at:, created_by:, environment_id:, metadata:, outcome_evaluations:, resource_arn:, resources:, stats:, status:, title:, updated_at:, usage:, working_directory:, execution_identity: nil, type: :session)
          #   A Managed Agents `session` on Amazon Bedrock.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSession} for more
          #   details.
          #
          #   @param id [String] Unique identifier of the session.
          #
          #   @param agent [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgent] The session's copy of its agent.
          #
          #   @param archived_at [Time, nil] When the session was archived. Null if not archived.
          #
          #   @param budget [Anthropic::Models::Beta::BetaManagedAgentsBudgetLimit, nil] The session's enforced spend ceiling, or null when no budget is set.
          #
          #   @param created_at [Time] When the session was created.
          #
          #   @param created_by [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil] The caller that created the session. Null when no creator was recorded.
          #
          #   @param environment_id [String] ARN of the sandbox where the session's built-in tools run.
          #
          #   @param metadata [Hash{Symbol=>String}] Arbitrary key-value metadata.
          #
          #   @param outcome_evaluations [Array<Anthropic::Models::Beta::BetaManagedAgentsOutcomeEvaluationResource>] Per-outcome evaluation state.
          #
          #   @param resource_arn [String, nil] ARN of the session itself, not of an IAM role. It never changes.
          #
          #   @param resources [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreResource, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountResource, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3ObjectResource, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathResource>] Resources of the session's sandbox.
          #
          #   @param stats [Anthropic::Models::Beta::BetaManagedAgentsSessionStats] Timing statistics for the session.
          #
          #   @param status [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSession::Status] Current status of the session.
          #
          #   @param title [String, nil] Human-readable session title. Null until set.
          #
          #   @param updated_at [Time] When the session was last updated.
          #
          #   @param usage [Anthropic::Models::Beta::BetaManagedAgentsSessionUsage] Cumulative token usage for the session.
          #
          #   @param working_directory [String] Absolute path in the sandbox where the session's built-in tools start.
          #
          #   @param execution_identity [Anthropic::Models::Beta::BetaManagedAgentsAWSRoleExecutionIdentity, nil] The IAM role that the session runs as, as an object…
          #
          #   @param type [Symbol, :session]

          # Current status of the session.
          #
          # @see Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSession#status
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
    end
  end
end
