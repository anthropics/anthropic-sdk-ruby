# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockUserToolConfirmationEvent < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent,
                  Anthropic::Internal::AnyHash
                )
              end

            # Unique identifier for this event.
            sig { returns(String) }
            attr_accessor :id

            # The confirmation result: 'allow' or 'deny'.
            sig do
              returns(
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent::Result::TaggedSymbol
              )
            end
            attr_accessor :result

            # The caller that sent this event. Null when no sender was recorded.
            sig do
              returns(
                T.nilable(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Variants
                )
              )
            end
            attr_accessor :sent_by

            # The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use`
            # event this confirmation answers. That event has `evaluated_permission` `ask`. A
            # `session.status_idle` event's `stop_reason.event_ids` field can also list the
            # id, but that event can come much later, or never.
            sig { returns(String) }
            attr_accessor :tool_use_id

            sig { returns(Symbol) }
            attr_accessor :type

            # Message providing context for a 'deny' decision.
            sig { returns(T.nilable(String)) }
            attr_reader :deny_message

            sig { params(deny_message: String).void }
            attr_writer :deny_message

            # Timestamp when the confirmation was processed. Omitted while the event is
            # queued.
            sig { returns(T.nilable(Time)) }
            attr_reader :processed_at

            sig { params(processed_at: Time).void }
            attr_writer :processed_at

            # Set by the server to the subagent thread this confirmation was routed to.
            # Omitted when it was routed to the primary thread.
            sig { returns(T.nilable(String)) }
            attr_reader :session_thread_id

            sig { params(session_thread_id: String).void }
            attr_writer :session_thread_id

            # A tool confirmation event that approves or denies a pending tool execution.
            sig do
              params(
                id: String,
                result:
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent::Result::OrSymbol,
                sent_by:
                  T.nilable(
                    T.any(
                      Anthropic::Beta::Bedrock::BetaManagedAgentsPersonActor::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsRoleActor::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsIAMUserActor::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsRootUserActor::OrHash
                    )
                  ),
                tool_use_id: String,
                deny_message: String,
                processed_at: Time,
                session_thread_id: String,
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Unique identifier for this event.
              id:,
              # The confirmation result: 'allow' or 'deny'.
              result:,
              # The caller that sent this event. Null when no sender was recorded.
              sent_by:,
              # The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use`
              # event this confirmation answers. That event has `evaluated_permission` `ask`. A
              # `session.status_idle` event's `stop_reason.event_ids` field can also list the
              # id, but that event can come much later, or never.
              tool_use_id:,
              # Message providing context for a 'deny' decision.
              deny_message: nil,
              # Timestamp when the confirmation was processed. Omitted while the event is
              # queued.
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
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent::Result::TaggedSymbol,
                  sent_by:
                    T.nilable(
                      Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Variants
                    ),
                  tool_use_id: String,
                  type: Symbol,
                  deny_message: String,
                  processed_at: Time,
                  session_thread_id: String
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
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent::Result
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              ALLOW =
                T.let(
                  :allow,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent::Result::TaggedSymbol
                )
              DENY =
                T.let(
                  :deny,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent::Result::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent::Result::TaggedSymbol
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
end
