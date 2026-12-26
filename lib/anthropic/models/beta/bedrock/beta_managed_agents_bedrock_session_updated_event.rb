# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockSessionUpdatedEvent < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   Unique identifier for this event.
          #
          #   @return [String]
          required :id, String

          # @!attribute processed_at
          #   Timestamp when the update was applied.
          #
          #   @return [Time]
          required :processed_at, Time

          # @!attribute sent_by
          #   The caller that made the update. Null when none was recorded.
          #
          #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil]
          required :sent_by,
                   union: -> { Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity },
                   nil?: true

          # @!attribute type
          #
          #   @return [Symbol, :"session.updated"]
          required :type, const: :"session.updated"

          # @!attribute agent
          #   The session's effective agent configuration after the update. Present only when
          #   the update changed `agent` (tools or mcp_servers); when present it is the full
          #   materialised snapshot, not a diff.
          #
          #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgent, nil]
          optional :agent, -> { Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgent }

          # @!attribute budget
          #   The session's budget after the update: the new budget when set or replaced, or
          #   null when the update removed it. Present only when the update changed the
          #   budget.
          #
          #   @return [Anthropic::Models::Beta::BetaManagedAgentsBudgetLimit, nil]
          optional :budget, -> { Anthropic::Beta::BetaManagedAgentsBudgetLimit }, nil?: true

          # @!attribute metadata
          #   The session's full metadata after the update, when this field has entries. If
          #   the field is absent or `{}`, the metadata did not change or was cleared. To get
          #   the metadata, read the session.
          #
          #   @return [Hash{Symbol=>String}, nil]
          optional :metadata, Anthropic::Internal::Type::HashOf[String]

          # @!attribute title
          #   The session's new title. Present only when the update changed it.
          #
          #   @return [String, nil]
          optional :title, String

          # @!method initialize(id:, processed_at:, sent_by:, agent: nil, budget: nil, metadata: nil, title: nil, type: :"session.updated")
          #   Emitted when a session update changed at least one field. The new configuration
          #   applies from the next turn.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionUpdatedEvent}
          #   for more details.
          #
          #   @param id [String] Unique identifier for this event.
          #
          #   @param processed_at [Time] Timestamp when the update was applied.
          #
          #   @param sent_by [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil] The caller that made the update. Null when none was recorded.
          #
          #   @param agent [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgent] The session's effective agent configuration after the update.
          #
          #   @param budget [Anthropic::Models::Beta::BetaManagedAgentsBudgetLimit, nil] The session's budget after the update: the new budget when set or replaced, or…
          #
          #   @param metadata [Hash{Symbol=>String}] The session's full metadata after the update, when this field has entries.
          #
          #   @param title [String] The session's new title. Present only when the update changed it.
          #
          #   @param type [Symbol, :"session.updated"]
        end
      end
    end
  end
end
