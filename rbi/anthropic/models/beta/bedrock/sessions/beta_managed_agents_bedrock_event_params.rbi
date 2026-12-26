# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          # Union type for event parameters that can be sent to a session on Amazon Bedrock.
          module BetaManagedAgentsBedrockEventParams
            extend Anthropic::Internal::Type::Union

            Variants =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEventParams,
                  Anthropic::Beta::Sessions::BetaManagedAgentsUserInterruptEventParams,
                  Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEventParams,
                  Anthropic::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEventParams,
                  Anthropic::Beta::Sessions::BetaManagedAgentsSystemMessageEventParams,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEventParams
                )
              end

            module Type
              extend Anthropic::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockEventParams::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              USER_MESSAGE =
                T.let(
                  :"user.message",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockEventParams::Type::TaggedSymbol
                )
              USER_INTERRUPT =
                T.let(
                  :"user.interrupt",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockEventParams::Type::TaggedSymbol
                )
              USER_TOOL_CONFIRMATION =
                T.let(
                  :"user.tool_confirmation",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockEventParams::Type::TaggedSymbol
                )
              USER_CUSTOM_TOOL_RESULT =
                T.let(
                  :"user.custom_tool_result",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockEventParams::Type::TaggedSymbol
                )
              SYSTEM_MESSAGE =
                T.let(
                  :"system.message",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockEventParams::Type::TaggedSymbol
                )
              USER_MCP_ELICITATION_RESPONSE =
                T.let(
                  :"user.mcp_elicitation_response",
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockEventParams::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockEventParams::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockEventParams::Variants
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
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockEventParams::Type::OrSymbol,
                content:
                  T.any(
                    T::Array[
                      T.any(
                        Anthropic::Beta::Sessions::BetaManagedAgentsTextBlock::OrHash,
                        Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockImageBlock::OrHash,
                        Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockDocumentBlock::OrHash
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
                session_thread_id: T.nilable(String),
                result:
                  Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEventParams::Result::OrSymbol,
                tool_use_id: String,
                deny_message: T.nilable(String),
                custom_tool_use_id: String,
                is_error: T.nilable(T::Boolean),
                mcp_elicitation_id: String,
                response:
                  T.any(
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationAccept::OrHash,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationDecline::OrHash,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationCancel::OrHash
                  )
              ).returns(
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockEventParams::Variants
              )
            end
            def self.new(
              type:,
              # Array of content blocks for the user message.
              content: nil,
              # If absent, interrupts every non-archived thread in a multiagent session (or the
              # primary alone in a single-agent session). If present, interrupts only the named
              # thread.
              session_thread_id: nil,
              # The confirmation result: 'allow' or 'deny'.
              result: nil,
              # The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use`
              # event this confirmation answers. That event has `evaluated_permission` `ask`.
              # Answer as soon as it arrives. A `session.status_idle`
              # [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list#beta_managed_agents_session_requires_action.event_ids)
              # `stop_reason.event_ids` field can also list the id, but that event can come much
              # later, or never.
              tool_use_id: nil,
              # Optional message providing context for a 'deny' decision. Only allowed when
              # result is 'deny'.
              deny_message: nil,
              # The id of the `agent.custom_tool_use` event this result corresponds to. A
              # `session.status_idle`
              # [event's](https://platform.claude.com/docs/en/api/beta/sessions/events/list#beta_managed_agents_session_requires_action.event_ids)
              # `stop_reason.event_ids` field can also list the id, but that event can come much
              # later, or never.
              custom_tool_use_id: nil,
              # Whether the tool execution resulted in an error.
              is_error: nil,
              # The id of the `agent.mcp_elicitation` event to answer. 1-128 characters,
              # starting with `sevt_`. An id that matches no such event in the session fails
              # with a 400 error. When the error has details, `error.details.error_code` is
              # `mcp_elicitation_not_found`.
              mcp_elicitation_id: nil,
              # The answer, as an object with `type` set to `accept`, `decline` or `cancel`, for
              # example `{"type": "accept"}`.
              response: nil
            )
            end
          end
        end
      end
    end
  end
end
