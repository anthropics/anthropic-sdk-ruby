# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockUserToolConfirmationEvent < Anthropic::Internal::Type::BaseModel
            # @!attribute id
            #   Unique identifier for this event.
            #
            #   @return [String]
            required :id, String

            # @!attribute result
            #   The confirmation result: 'allow' or 'deny'.
            #
            #   @return [Symbol, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent::Result]
            required :result,
                     enum: -> {
                       Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent::Result
                     }

            # @!attribute sent_by
            #   The caller that sent this event. Null when no sender was recorded.
            #
            #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil]
            required :sent_by,
                     union: -> { Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity },
                     nil?: true

            # @!attribute tool_use_id
            #   The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use`
            #   event this confirmation answers. That event has `evaluated_permission` `ask`. A
            #   `session.status_idle` event's `stop_reason.event_ids` field can also list the
            #   id, but that event can come much later, or never.
            #
            #   @return [String]
            required :tool_use_id, String

            # @!attribute type
            #
            #   @return [Symbol, :"user.tool_confirmation"]
            required :type, const: :"user.tool_confirmation"

            # @!attribute deny_message
            #   Message providing context for a 'deny' decision.
            #
            #   @return [String, nil]
            optional :deny_message, String

            # @!attribute processed_at
            #   Timestamp when the confirmation was processed. Omitted while the event is
            #   queued.
            #
            #   @return [Time, nil]
            optional :processed_at, Time

            # @!attribute session_thread_id
            #   Set by the server to the subagent thread this confirmation was routed to.
            #   Omitted when it was routed to the primary thread.
            #
            #   @return [String, nil]
            optional :session_thread_id, String

            # @!method initialize(id:, result:, sent_by:, tool_use_id:, deny_message: nil, processed_at: nil, session_thread_id: nil, type: :"user.tool_confirmation")
            #   A tool confirmation event that approves or denies a pending tool execution.
            #
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent}
            #   for more details.
            #
            #   @param id [String] Unique identifier for this event.
            #
            #   @param result [Symbol, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent::Result] The confirmation result: 'allow' or 'deny'.
            #
            #   @param sent_by [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil] The caller that sent this event. Null when no sender was recorded.
            #
            #   @param tool_use_id [String] The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use`…
            #
            #   @param deny_message [String] Message providing context for a 'deny' decision.
            #
            #   @param processed_at [Time] Timestamp when the confirmation was processed.
            #
            #   @param session_thread_id [String] Set by the server to the subagent thread this confirmation was routed to.
            #
            #   @param type [Symbol, :"user.tool_confirmation"]

            # The confirmation result: 'allow' or 'deny'.
            #
            # @see Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent#result
            module Result
              extend Anthropic::Internal::Type::Enum

              ALLOW = :allow
              DENY = :deny

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end
      end
    end
  end
end
