# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          # Union type for events that can be sent to a session on Amazon Bedrock, as the
          # server returns them.
          module BetaManagedAgentsBedrockInputEvent
            extend Anthropic::Internal::Type::Union

            discriminator :type

            # A user message event in the session conversation.
            variant :"user.message",
                    -> { Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent }

            # An interrupt event that pauses agent execution and returns control to the user.
            variant :"user.interrupt",
                    -> { Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserInterruptEvent }

            # A tool confirmation event that approves or denies a pending tool execution.
            variant :"user.tool_confirmation",
                    -> {
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent
                    }

            # Event sent by the client providing the result of a custom tool execution.
            variant :"user.custom_tool_result",
                    -> {
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent
                    }

            # A mid-conversation system message event. Carries system-role content that is appended to the session as a `role: "system"` turn.
            variant :"system.message",
                    -> { Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSystemMessageEvent }

            # An answer to an `agent.mcp_elicitation`, as the service returns it. The event list holds only the answer that the service applied. The response to your send-events request holds this event for every answer, even for an answer that the service did not apply.
            variant :"user.mcp_elicitation_response",
                    -> {
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEvent
                    }

            module Type
              extend Anthropic::Internal::Type::Enum

              USER_MESSAGE = :"user.message"
              USER_INTERRUPT = :"user.interrupt"
              USER_TOOL_CONFIRMATION = :"user.tool_confirmation"
              USER_CUSTOM_TOOL_RESULT = :"user.custom_tool_result"
              SYSTEM_MESSAGE = :"system.message"
              USER_MCP_ELICITATION_RESPONSE = :"user.mcp_elicitation_response"

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @!method self.variants
            #   @return [Array(Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserInterruptEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSystemMessageEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEvent)]

            # Creates a new instance of the variant class whose `type` matches the given
            # value, passing the remaining arguments to its constructor.
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockInputEvent}
            # for more details.
            #
            # @param type [Symbol, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockInputEvent::Type, String]
            #
            # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
            #
            #   @option args [String] :id Unique identifier for this event.
            #
            #   @option args [Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsImageBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsDocumentBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsRedactedBlock>, Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsImageBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsDocumentBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSearchResultBlock>, Array<Anthropic::Models::Beta::BetaManagedAgentsSystemContentBlock>] :content Array of content blocks comprising the user message.
            #
            #   @option args [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil] :sent_by The caller that sent this event. Null when no sender was recorded.
            #
            #   @option args [Time, Time, nil] :processed_at Timestamp when the agent finished processing this message.
            #
            #   @option args [String, String, nil] :session_thread_id If absent, interrupts every non-archived thread in a multiagent session (or the…
            #
            #   @option args [Symbol, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent::Result] :result The confirmation result: 'allow' or 'deny'.
            #
            #   @option args [String] :tool_use_id The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use`…
            #
            #   @option args [String] :deny_message Message providing context for a 'deny' decision.
            #
            #   @option args [String] :custom_tool_use_id The id of the `agent.custom_tool_use` event this result corresponds to.
            #
            #   @option args [Boolean] :is_error Whether the tool execution resulted in an error.
            #
            #   @option args [String] :mcp_elicitation_id The id of the `agent.mcp_elicitation` event that this answers.
            #
            #   @option args [Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationAccept, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationDecline, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationCancel] :response The answer.
            #
            # @raise [ArgumentError]
            # @return [Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserInterruptEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSystemMessageEvent, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEvent]
            def self.new(type:, **args)
              case type.to_sym
              when :"user.message"
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent.new(**args)
              when :"user.interrupt"
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserInterruptEvent.new(**args)
              when :"user.tool_confirmation"
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserToolConfirmationEvent.new(
                  **args
                )
              when :"user.custom_tool_result"
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent.new(
                  **args
                )
              when :"system.message"
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSystemMessageEvent.new(**args)
              when :"user.mcp_elicitation_response"
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEvent.new(
                  **args
                )
              else
                raise ArgumentError, "unknown type: #{type}"
              end
            end
          end
        end
      end
    end
  end
end
