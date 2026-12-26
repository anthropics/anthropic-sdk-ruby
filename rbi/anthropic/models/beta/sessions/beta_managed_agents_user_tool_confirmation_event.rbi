# typed: strong

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsUserToolConfirmationEvent < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent,
                Anthropic::Internal::AnyHash
              )
            end

          # Unique identifier for this event.
          sig { returns(String) }
          attr_accessor :id

          # The confirmation result: 'allow' or 'deny'.
          sig do
            returns(
              Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent::Result::TaggedSymbol
            )
          end
          attr_accessor :result

          # The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use`
          # event this confirmation answers. That event has `evaluated_permission` `ask`. A
          # `session.status_idle`
          # [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list#beta_managed_agents_session_requires_action.event_ids)
          # `stop_reason.event_ids` field can also list the id, but that event can come much
          # later, or never.
          sig { returns(String) }
          attr_accessor :tool_use_id

          sig { returns(Symbol) }
          attr_accessor :type

          # Optional message providing context for a 'deny' decision. Only allowed when
          # result is 'deny'.
          sig { returns(T.nilable(String)) }
          attr_accessor :deny_message

          # Timestamp when the confirmation was processed.
          sig { returns(T.nilable(Time)) }
          attr_accessor :processed_at

          # Set by the server to the subagent thread this confirmation was routed to.
          # Omitted when it was routed to the primary thread.
          sig { returns(T.nilable(String)) }
          attr_accessor :session_thread_id

          # A tool confirmation event that approves or denies a pending tool execution.
          sig do
            params(
              id: String,
              result:
                Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent::Result::OrSymbol,
              tool_use_id: String,
              deny_message: T.nilable(String),
              processed_at: T.nilable(Time),
              session_thread_id: T.nilable(String),
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Unique identifier for this event.
            id:,
            # The confirmation result: 'allow' or 'deny'.
            result:,
            # The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use`
            # event this confirmation answers. That event has `evaluated_permission` `ask`. A
            # `session.status_idle`
            # [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list#beta_managed_agents_session_requires_action.event_ids)
            # `stop_reason.event_ids` field can also list the id, but that event can come much
            # later, or never.
            tool_use_id:,
            # Optional message providing context for a 'deny' decision. Only allowed when
            # result is 'deny'.
            deny_message: nil,
            # Timestamp when the confirmation was processed.
            processed_at: nil,
            # Set by the server to the subagent thread this confirmation was routed to.
            # Omitted when it was routed to the primary thread.
            session_thread_id: nil,
            type: :"user.tool_confirmation"
          )
          end

          sig do
            override.returns(
              {
                id: String,
                result:
                  Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent::Result::TaggedSymbol,
                tool_use_id: String,
                type: Symbol,
                deny_message: T.nilable(String),
                processed_at: T.nilable(Time),
                session_thread_id: T.nilable(String)
              }
            )
          end
          def to_hash
          end

          # The confirmation result: 'allow' or 'deny'.
          module Result
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent::Result
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ALLOW =
              T.let(
                :allow,
                Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent::Result::TaggedSymbol
              )
            DENY =
              T.let(
                :deny,
                Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent::Result::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEvent::Result::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end
      end
    end
  end
end
