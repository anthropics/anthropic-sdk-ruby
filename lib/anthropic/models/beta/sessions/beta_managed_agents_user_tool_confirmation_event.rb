# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsUserToolConfirmationEvent < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   Unique identifier for this event.
          #
          #   @return [String]
          required :id, String

          # @!attribute result
          #   The confirmation result: 'allow' or 'deny'.
          #
          #   @return [Symbol, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent::Result]
          required :result,
                   enum: -> { Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent::Result }

          # @!attribute tool_use_id
          #   The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use`
          #   event this confirmation answers. That event has `evaluated_permission` `ask`. A
          #   `session.status_idle`
          #   [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list#beta_managed_agents_session_requires_action.event_ids)
          #   `stop_reason.event_ids` field can also list the id, but that event can come much
          #   later, or never.
          #
          #   @return [String]
          required :tool_use_id, String

          # @!attribute type
          #
          #   @return [Symbol, :"user.tool_confirmation"]
          required :type, const: :"user.tool_confirmation"

          # @!attribute deny_message
          #   Optional message providing context for a 'deny' decision. Only allowed when
          #   result is 'deny'.
          #
          #   @return [String, nil]
          optional :deny_message, String, nil?: true

          # @!attribute processed_at
          #   Timestamp when the confirmation was processed.
          #
          #   @return [Time, nil]
          optional :processed_at, Time, nil?: true

          # @!attribute session_thread_id
          #   Set by the server to the subagent thread this confirmation was routed to.
          #   Omitted when it was routed to the primary thread.
          #
          #   @return [String, nil]
          optional :session_thread_id, String, nil?: true

          # @!method initialize(id:, result:, tool_use_id:, deny_message: nil, processed_at: nil, session_thread_id: nil, type: :"user.tool_confirmation")
          #   A tool confirmation event that approves or denies a pending tool execution.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent}
          #   for more details.
          #
          #   @param id [String] Unique identifier for this event.
          #
          #   @param result [Symbol, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent::Result] The confirmation result: 'allow' or 'deny'.
          #
          #   @param tool_use_id [String] The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use`
          #
          #   @param deny_message [String, nil] Optional message providing context for a 'deny' decision. Only allowed when resu
          #
          #   @param processed_at [Time, nil] Timestamp when the confirmation was processed.
          #
          #   @param session_thread_id [String, nil] Set by the server to the subagent thread this confirmation was routed to. Omitte
          #
          #   @param type [Symbol, :"user.tool_confirmation"]

          # The confirmation result: 'allow' or 'deny'.
          #
          # @see Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent#result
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
