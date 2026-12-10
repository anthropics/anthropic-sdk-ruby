# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          # Union type for event parameters that can be sent to a session on Amazon Bedrock.
          module BetaManagedAgentsBedrockEventParams
            extend Anthropic::Internal::Type::Union

            discriminator :type

            # Parameters for sending a user message to the session.
            variant :"user.message",
                    -> { Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEventParams }

            # Parameters for sending an interrupt to pause the agent.
            variant :"user.interrupt",
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsUserInterruptEventParams }

            # Parameters for confirming or denying a tool execution request.
            variant :"user.tool_confirmation",
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEventParams }

            # Parameters for providing the result of a custom tool execution.
            variant :"user.custom_tool_result",
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEventParams }

            # Privileged context for the accompanying turn and all subsequent turns, appended to the session's system context as a `role: "system"` turn rather than replacing the top-level system prompt. At most one per request: it must be the final event and immediately follow the `user.message`, `user.tool_result`, or `user.custom_tool_result` it accompanies. Only supported on models that accept mid-conversation system messages.
            variant :"system.message",
                    -> { Anthropic::Beta::Sessions::BetaManagedAgentsSystemMessageEventParams }

            # Parameters for answering an `agent.mcp_elicitation` event. Your application must send it while signed in as the person who created the session. Signing in at the link does not complete a consent: after it, the browser returns to your application, and your application reports that return on a route that AWS defines, with the credentials of whoever is signed in to your application in that browser.
            #
            # Send `accept` after that step, or in the other cases that `accept` lists. Amazon Bedrock can also send `accept` after that step, as the person. A second answer has no effect, so your application can always send its own. Send `decline` if the person says no, and `cancel` if the person leaves without choosing. An answer, an interrupt, an archive or a delete does not disable the link or take back a consent.
            #
            # The service applies only the first answer. A 200 response does not show that the service applied your answer. On a session that accepts events, a repeated answer gets a 200 response, and so does an answer after the call has ended. To find the applied answer, look in the session's event list, not a child thread's, for an event with this `mcp_elicitation_id`. If there is none, the elicitation still waits only if its id is in `stop_reason.event_ids` of the latest status event of a thread that is not `terminated`.
            #
            # A send-events request that holds this event can also hold other `user.mcp_elicitation_response` events and `user.interrupt` events, and fails with a 400 error if it holds any other type. Events apply in the order sent, so an `accept` followed by a `user.interrupt` that reaches the thread makes no tool call. If the service does not support MCP elicitation, a request that holds this event fails with a 400 error.
            variant :"user.mcp_elicitation_response",
                    -> {
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEventParams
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
            #   @return [Array(Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserInterruptEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSystemMessageEventParams, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEventParams)]

            # Creates a new instance of the variant class whose `type` matches the given
            # value, passing the remaining arguments to its constructor.
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockEventParams}
            # for more details.
            #
            # @param type [Symbol, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockEventParams::Type, String]
            #
            # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
            #
            #   @option args [Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockImageBlock, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockDocumentBlock>, Array<Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsImageBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsDocumentBlock, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSearchResultBlock>, Array<Anthropic::Models::Beta::BetaManagedAgentsSystemContentBlock>] :content Array of content blocks for the user message.
            #
            #   @option args [String, nil] :session_thread_id If absent, interrupts every non-archived thread in a multiagent session (or the
            #
            #   @option args [Symbol, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEventParams::Result] :result The confirmation result: 'allow' or 'deny'.
            #
            #   @option args [String] :tool_use_id The id of the `agent.tool_use`, `agent.mcp_tool_use` or `agent.custom_tool_use`
            #
            #   @option args [String, nil] :deny_message Optional message providing context for a 'deny' decision. Only allowed when resu
            #
            #   @option args [String] :custom_tool_use_id The id of the `agent.custom_tool_use` event this result corresponds to. A
            #
            #   @option args [Boolean, nil] :is_error Whether the tool execution resulted in an error.
            #
            #   @option args [String] :mcp_elicitation_id The id of the `agent.mcp_elicitation` event to answer. 1-128 characters, startin
            #
            #   @option args [Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationAccept, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationDecline, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationCancel] :response The answer, as an object with `type` set to `accept`, `decline` or `cancel`, for
            #
            # @raise [ArgumentError]
            # @return [Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserInterruptEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEventParams, Anthropic::Models::Beta::Sessions::BetaManagedAgentsSystemMessageEventParams, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEventParams]
            def self.new(type:, **args)
              case type.to_sym
              when :"user.message"
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEventParams.new(**args)
              when :"user.interrupt"
                Anthropic::Beta::Sessions::BetaManagedAgentsUserInterruptEventParams.new(**args)
              when :"user.tool_confirmation"
                Anthropic::Beta::Sessions::BetaManagedAgentsUserToolConfirmationEventParams.new(**args)
              when :"user.custom_tool_result"
                Anthropic::Beta::Sessions::BetaManagedAgentsUserCustomToolResultEventParams.new(**args)
              when :"system.message"
                Anthropic::Beta::Sessions::BetaManagedAgentsSystemMessageEventParams.new(**args)
              when :"user.mcp_elicitation_response"
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEventParams.new(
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
