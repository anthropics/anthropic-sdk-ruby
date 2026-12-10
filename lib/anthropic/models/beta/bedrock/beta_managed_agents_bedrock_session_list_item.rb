# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        # @see Anthropic::Resources::Beta::Bedrock::BedrockSessions#list
        class BetaManagedAgentsBedrockSessionListItem < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   Unique identifier of the session.
          #
          #   @return [String]
          required :id, String

          # @!attribute agent
          #   The ID and the version of the agent that the session was created from. Retrieve
          #   the session to read its copy of the agent.
          #
          #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemAgent]
          required :agent, -> { Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemAgent }

          # @!attribute archived_at
          #   When the session was archived. Null if not archived.
          #
          #   @return [Time, nil]
          required :archived_at, Time, nil?: true

          # @!attribute created_at
          #   When the session was created.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute created_by_me
          #   True when the caller that made this list request created the session. Otherwise
          #   false.
          #
          #   @return [Boolean]
          required :created_by_me, Anthropic::Internal::Type::Boolean

          # @!attribute resource_arn
          #   ARN of the session itself, not of an IAM role. It never changes. Null for a
          #   session that was created without one.
          #
          #   @return [String, nil]
          required :resource_arn, String, nil?: true

          # @!attribute resources
          #   The session's memory store resources, each as its type tag and two IDs. A list
          #   shows no other kind of resource: a session whose resources are all of other
          #   kinds has an empty list here. Retrieve the session to read every resource in
          #   full.
          #
          #   @return [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemMemoryStoreResource>]
          required :resources,
                   -> {
                     Anthropic::Internal::Type::ArrayOf[
                       Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemMemoryStoreResource
                     ]
                   }

          # @!attribute status
          #   Current status of the session.
          #
          #   @return [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItem::Status]
          required :status,
                   enum: -> { Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItem::Status }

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
          #   Cumulative token usage for the session. A list returns only `input_tokens` and
          #   `output_tokens`.
          #
          #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemUsage, nil]
          required :usage,
                   -> { Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemUsage },
                   nil?: true

          # @!method initialize(id:, agent:, archived_at:, created_at:, created_by_me:, resource_arn:, resources:, status:, title:, updated_at:, usage:, type: :session)
          #   A Managed Agents `session` on Amazon Bedrock, as the list of sessions returns
          #   it. This type has only these fields. Of a session's resources, a list shows only
          #   the memory stores, each as its type tag and two IDs. To read the other fields,
          #   such as `metadata`, `stats`, the full `agent` and every resource in full,
          #   retrieve the session by its `id`.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItem} for
          #   more details.
          #
          #   @param id [String] Unique identifier of the session.
          #
          #   @param agent [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemAgent] The ID and the version of the agent that the session was created from. Retrieve
          #
          #   @param archived_at [Time, nil] When the session was archived. Null if not archived.
          #
          #   @param created_at [Time] When the session was created.
          #
          #   @param created_by_me [Boolean] True when the caller that made this list request created the session. Otherwise
          #
          #   @param resource_arn [String, nil] ARN of the session itself, not of an IAM role. It never changes. Null for a sess
          #
          #   @param resources [Array<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemMemoryStoreResource>] The session's memory store resources, each as its type tag and two IDs. A list s
          #
          #   @param status [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItem::Status] Current status of the session.
          #
          #   @param title [String, nil] Human-readable session title. Null until set.
          #
          #   @param updated_at [Time] When the session was last updated.
          #
          #   @param usage [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemUsage, nil] Cumulative token usage for the session. A list returns only `input_tokens` and
          #
          #   @param type [Symbol, :session]

          # Current status of the session.
          #
          # @see Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItem#status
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
