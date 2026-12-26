# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockSystemMessageEvent < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   Unique identifier for this event.
          #
          #   @return [String]
          required :id, String

          # @!attribute content
          #   System content blocks. Text-only.
          #
          #   @return [Array<Anthropic::Models::Beta::BetaManagedAgentsSystemContentBlock>]
          required :content,
                   -> {
                     Anthropic::Internal::Type::ArrayOf[Anthropic::Beta::BetaManagedAgentsSystemContentBlock]
                   }

          # @!attribute sent_by
          #   The caller that sent this event. Null when no sender was recorded.
          #
          #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil]
          required :sent_by,
                   union: -> { Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity },
                   nil?: true

          # @!attribute type
          #
          #   @return [Symbol, :"system.message"]
          required :type, const: :"system.message"

          # @!attribute processed_at
          #   Timestamp when this system message was processed. Omitted while the event is
          #   queued.
          #
          #   @return [Time, nil]
          optional :processed_at, Time

          # @!method initialize(id:, content:, sent_by:, processed_at: nil, type: :"system.message")
          #   A mid-conversation system message event. Carries system-role content that is
          #   appended to the session as a `role: "system"` turn.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSystemMessageEvent}
          #   for more details.
          #
          #   @param id [String] Unique identifier for this event.
          #
          #   @param content [Array<Anthropic::Models::Beta::BetaManagedAgentsSystemContentBlock>] System content blocks. Text-only.
          #
          #   @param sent_by [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil] The caller that sent this event. Null when no sender was recorded.
          #
          #   @param processed_at [Time] Timestamp when this system message was processed.
          #
          #   @param type [Symbol, :"system.message"]
        end
      end
    end
  end
end
