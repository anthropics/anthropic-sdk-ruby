# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockUserMCPElicitationResponseEvent < Anthropic::Internal::Type::BaseModel
            # @!attribute id
            #   Unique identifier for this event.
            #
            #   @return [String]
            required :id, String

            # @!attribute mcp_elicitation_id
            #   The id of the `agent.mcp_elicitation` event that this answers.
            #
            #   @return [String]
            required :mcp_elicitation_id, String

            # @!attribute processed_at
            #   Timestamp when the service applied the answer. Null until then, so it is always
            #   null in the response to your send-events request.
            #
            #   @return [Time, nil]
            required :processed_at, Time, nil?: true

            # @!attribute response
            #   The answer. More types can be added: if you read a type that you do not
            #   recognize, treat the elicitation as answered.
            #
            #   @return [Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationAccept, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationDecline, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationCancel]
            required :response,
                     union: -> {
                       Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationResponse
                     }

            # @!attribute sent_by
            #   The caller that sent this event. Null when no sender was recorded.
            #
            #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil]
            required :sent_by,
                     union: -> { Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity },
                     nil?: true

            # @!attribute session_thread_id
            #   The id of the child thread that waited. Null if the primary thread made the
            #   call. It can also be null in the response to your send-events request, for an
            #   answer that the service did not apply. This event is in the primary thread's
            #   stream.
            #
            #   @return [String, nil]
            required :session_thread_id, String, nil?: true

            # @!attribute type
            #
            #   @return [Symbol, :"user.mcp_elicitation_response"]
            required :type, const: :"user.mcp_elicitation_response"

            # @!method initialize(id:, mcp_elicitation_id:, processed_at:, response:, sent_by:, session_thread_id:, type: :"user.mcp_elicitation_response")
            #   An answer to an `agent.mcp_elicitation`, as the service returns it. The event
            #   list holds only the answer that the service applied. The response to your
            #   send-events request holds this event for every answer, even for an answer that
            #   the service did not apply.
            #
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEvent}
            #   for more details.
            #
            #   @param id [String] Unique identifier for this event.
            #
            #   @param mcp_elicitation_id [String] The id of the `agent.mcp_elicitation` event that this answers.
            #
            #   @param processed_at [Time, nil] Timestamp when the service applied the answer.
            #
            #   @param response [Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationAccept, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationDecline, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationCancel] The answer.
            #
            #   @param sent_by [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil] The caller that sent this event. Null when no sender was recorded.
            #
            #   @param session_thread_id [String, nil] The id of the child thread that waited.
            #
            #   @param type [Symbol, :"user.mcp_elicitation_response"]
          end
        end
      end
    end
  end
end
