# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockUserInterruptEvent < Anthropic::Internal::Type::BaseModel
            # @!attribute id
            #   Unique identifier for this event.
            #
            #   @return [String]
            required :id, String

            # @!attribute sent_by
            #   The caller that sent this event. Null when no sender was recorded.
            #
            #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil]
            required :sent_by,
                     union: -> { Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity },
                     nil?: true

            # @!attribute type
            #
            #   @return [Symbol, :"user.interrupt"]
            required :type, const: :"user.interrupt"

            # @!attribute processed_at
            #   Timestamp when the interrupt was processed. Omitted while the event is queued.
            #
            #   @return [Time, nil]
            optional :processed_at, Time

            # @!attribute session_thread_id
            #   If absent, interrupts every non-archived thread in a multiagent session (or the
            #   primary alone in a single-agent session). If present, interrupts only the named
            #   thread.
            #
            #   @return [String, nil]
            optional :session_thread_id, String

            # @!method initialize(id:, sent_by:, processed_at: nil, session_thread_id: nil, type: :"user.interrupt")
            #   An interrupt event that pauses agent execution and returns control to the user.
            #
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserInterruptEvent}
            #   for more details.
            #
            #   @param id [String] Unique identifier for this event.
            #
            #   @param sent_by [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil] The caller that sent this event. Null when no sender was recorded.
            #
            #   @param processed_at [Time] Timestamp when the interrupt was processed. Omitted while the event is queued.
            #
            #   @param session_thread_id [String] If absent, interrupts every non-archived thread in a multiagent session (or the…
            #
            #   @param type [Symbol, :"user.interrupt"]
          end
        end
      end
    end
  end
end
