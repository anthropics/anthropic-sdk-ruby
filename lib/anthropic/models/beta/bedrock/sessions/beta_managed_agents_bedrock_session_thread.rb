# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          # @see Anthropic::Resources::Beta::Bedrock::BedrockSessions::BedrockThreads#retrieve
          class BetaManagedAgentsBedrockSessionThread < Anthropic::Internal::Type::BaseModel
            # @!attribute id
            #   Unique identifier for this thread.
            #
            #   @return [String]
            required :id, String

            # @!attribute agent
            #   Resolved agent definition for this thread. Snapshot of the agent at thread
            #   creation time.
            #
            #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionThreadAgent]
            required :agent, -> { Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionThreadAgent }

            # @!attribute archived_at
            #   When the thread was archived. Null if not archived.
            #
            #   @return [Time, nil]
            required :archived_at, Time, nil?: true

            # @!attribute created_at
            #   When the thread was created.
            #
            #   @return [Time]
            required :created_at, Time

            # @!attribute parent_thread_id
            #   Parent thread that spawned this thread. Null for the primary thread.
            #
            #   @return [String, nil]
            required :parent_thread_id, String, nil?: true

            # @!attribute session_id
            #   The session this thread belongs to.
            #
            #   @return [String]
            required :session_id, String

            # @!attribute stats
            #   Timing statistics for this thread. Null until the thread first runs.
            #
            #   @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStats, nil]
            required :stats, -> { Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStats }, nil?: true

            # @!attribute status
            #   Current execution status of the thread.
            #
            #   @return [Symbol, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatus]
            required :status, enum: -> { Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadStatus }

            # @!attribute type
            #
            #   @return [Symbol, :session_thread]
            required :type, const: :session_thread

            # @!attribute updated_at
            #   When the thread was last updated.
            #
            #   @return [Time]
            required :updated_at, Time

            # @!attribute usage
            #   Cumulative token usage for this thread. Null until the thread first runs.
            #
            #   @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadUsage, nil]
            required :usage, -> { Anthropic::Beta::Sessions::BetaManagedAgentsSessionThreadUsage }, nil?: true

            # @!method initialize(id:, agent:, archived_at:, created_at:, parent_thread_id:, session_id:, stats:, status:, updated_at:, usage:, type: :session_thread)
            #   An execution thread within a `session` on Amazon Bedrock. Each session has one
            #   primary thread plus zero or more child threads.
            #
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockSessionThread}
            #   for more details.
            #
            #   @param id [String] Unique identifier for this thread.
            #
            #   @param agent [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionThreadAgent] Resolved agent definition for this thread. Snapshot of the agent at thread creat
            #
            #   @param archived_at [Time, nil] When the thread was archived. Null if not archived.
            #
            #   @param created_at [Time] When the thread was created.
            #
            #   @param parent_thread_id [String, nil] Parent thread that spawned this thread. Null for the primary thread.
            #
            #   @param session_id [String] The session this thread belongs to.
            #
            #   @param stats [Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStats, nil] Timing statistics for this thread. Null until the thread first runs.
            #
            #   @param status [Symbol, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadStatus] Current execution status of the thread.
            #
            #   @param updated_at [Time] When the thread was last updated.
            #
            #   @param usage [Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionThreadUsage, nil] Cumulative token usage for this thread. Null until the thread first runs.
            #
            #   @param type [Symbol, :session_thread]
          end
        end
      end
    end
  end
end
