# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          # Union type for events that can be sent to a session on Amazon Bedrock, as the
          # server returns them.
          module BetaManagedAgentsBedrockInputEvent
            extend Anthropic::Internal::Type::Union

            Variants =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserInterruptEvent,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSystemMessageEvent,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEvent
                )
              end

            module Type
              extend Anthropic::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockInputEvent::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              USER_MESSAGE =
                T.let(
                  :"user.message",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockInputEvent::Type::TaggedSymbol
                )
              USER_INTERRUPT =
                T.let(
                  :"user.interrupt",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockInputEvent::Type::TaggedSymbol
                )
              USER_TOOL_CONFIRMATION =
                T.let(
                  :"user.tool_confirmation",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockInputEvent::Type::TaggedSymbol
                )
              USER_CUSTOM_TOOL_RESULT =
                T.let(
                  :"user.custom_tool_result",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockInputEvent::Type::TaggedSymbol
                )
              SYSTEM_MESSAGE =
                T.let(
                  :"system.message",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockInputEvent::Type::TaggedSymbol
                )
              USER_MCP_ELICITATION_RESPONSE =
                T.let(
                  :"user.mcp_elicitation_response",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockInputEvent::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockInputEvent::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockInputEvent::Variants
                ]
              )
            end
            def self.variants
            end

            # Creates a new instance of the variant class whose `type` matches the given
            # value, passing the remaining arguments to its constructor.
            sig do
              params(
                type:
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockInputEvent::Type::OrSymbol,
                id: String,
                sent_by:
                  T.nilable(
                    T.any(
                      Anthropic::Beta::Bedrock::BetaManagedAgentsPersonActor::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsRoleActor::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsIAMUserActor::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsRootUserActor::OrHash
                    )
                  ),
                content:
                  T.any(
                    T::Array[
                      T.any(
                        Anthropic::Beta::Sessions::BetaManagedAgentsTextBlock::OrHash,
                        Anthropic::Beta::Sessions::BetaManagedAgentsImageBlock::OrHash,
                        Anthropic::Beta::Sessions::BetaManagedAgentsDocumentBlock::OrHash,
                        Anthropic::Beta::Sessions::BetaManagedAgentsRedactedBlock::OrHash
                      )
                    ],
                    T::Array[
                      T.any(
                        Anthropic::Beta::Sessions::BetaManagedAgentsTextBlock::OrHash,
                        Anthropic::Beta::Sessions::BetaManagedAgentsImageBlock::OrHash,
                        Anthropic::Beta::Sessions::BetaManagedAgentsDocumentBlock::OrHash,
                        Anthropic::Beta::Sessions::BetaManagedAgentsSearchResultBlock::OrHash
                      )
                    ],
                    T::Array[
                      Anthropic::Beta::BetaManagedAgentsSystemContentBlock::OrHash
                    ]
                  ),
                processed_at: T.any(Time, T.nilable(Time)),
                session_thread_id: T.any(String, T.nilable(String)),
                result:
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent::Result::OrSymbol,
                tool_use_id: String,
                deny_message: String,
                custom_tool_use_id: String,
                is_error: T::Boolean,
                mcp_elicitation_id: String,
                response:
                  T.any(
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationAccept::OrHash,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationDecline::OrHash,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationCancel::OrHash
                  )
              ).returns(
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockInputEvent::Variants
              )
            end
            def self.new(
              type:,
              # Unique identifier for this event.
              id:,
              # The caller that sent this event. Null when no sender was recorded.
              sent_by:,
              # Array of content blocks comprising the user message.
              content: nil,
              # Timestamp when the agent finished processing this message. Omitted while the
              # event is queued.
              processed_at: nil,
              # If absent, interrupts every non-archived thread in a multiagent session (or the
              # primary alone in a single-agent session). If present, interrupts only the named
              # thread.
              session_thread_id: nil,
              # The confirmation result: 'allow' or 'deny'.
              result: nil,
              # The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use`
              # event this confirmation answers. That event has `evaluated_permission` `ask`. A
              # `session.status_idle` event's `stop_reason.event_ids` field can also list the
              # id, but that event can come much later, or never.
              tool_use_id: nil,
              # Message providing context for a 'deny' decision.
              deny_message: nil,
              # The id of the `agent.custom_tool_use` event this result corresponds to. A
              # `session.status_idle` event's `stop_reason.event_ids` field can also list the
              # id, but that event can come much later, or never.
              custom_tool_use_id: nil,
              # Whether the tool execution resulted in an error.
              is_error: nil,
              # The id of the `agent.mcp_elicitation` event that this answers.
              mcp_elicitation_id: nil,
              # The answer. More types can be added: if you read a type that you do not
              # recognize, treat the elicitation as answered.
              response: nil
            )
            end
          end
        end
      end
    end
  end
end
