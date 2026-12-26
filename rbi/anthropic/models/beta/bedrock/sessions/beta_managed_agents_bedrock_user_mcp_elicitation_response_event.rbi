# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockUserMCPElicitationResponseEvent < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMCPElicitationResponseEvent,
                  Anthropic::Internal::AnyHash
                )
              end

            # Unique identifier for this event.
            sig { returns(String) }
            attr_accessor :id

            # The id of the `agent.mcp_elicitation` event that this answers.
            sig { returns(String) }
            attr_accessor :mcp_elicitation_id

            # Timestamp when the service applied the answer. Null until then, so it is always
            # null in the response to your send-events request.
            sig { returns(T.nilable(Time)) }
            attr_accessor :processed_at

            # The answer. More types can be added: if you read a type that you do not
            # recognize, treat the elicitation as answered.
            sig do
              returns(
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationResponse::Variants
              )
            end
            attr_accessor :response

            # The caller that sent this event. Null when no sender was recorded.
            sig do
              returns(
                T.nilable(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Variants
                )
              )
            end
            attr_accessor :sent_by

            # The id of the child thread that waited. Null if the primary thread made the
            # call. It can also be null in the response to your send-events request, for an
            # answer that the service did not apply. This event is in the primary thread's
            # stream.
            sig { returns(T.nilable(String)) }
            attr_accessor :session_thread_id

            sig { returns(Symbol) }
            attr_accessor :type

            # An answer to an `agent.mcp_elicitation`, as the service returns it. The event
            # list holds only the answer that the service applied. The response to your
            # send-events request holds this event for every answer, even for an answer that
            # the service did not apply.
            sig do
              params(
                id: String,
                mcp_elicitation_id: String,
                processed_at: T.nilable(Time),
                response:
                  T.any(
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationAccept::OrHash,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationDecline::OrHash,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationCancel::OrHash
                  ),
                sent_by:
                  T.nilable(
                    T.any(
                      Anthropic::Beta::Bedrock::BetaManagedAgentsPersonActor::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsRoleActor::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsIAMUserActor::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsRootUserActor::OrHash
                    )
                  ),
                session_thread_id: T.nilable(String),
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Unique identifier for this event.
              id:,
              # The id of the `agent.mcp_elicitation` event that this answers.
              mcp_elicitation_id:,
              # Timestamp when the service applied the answer. Null until then, so it is always
              # null in the response to your send-events request.
              processed_at:,
              # The answer. More types can be added: if you read a type that you do not
              # recognize, treat the elicitation as answered.
              response:,
              # The caller that sent this event. Null when no sender was recorded.
              sent_by:,
              # The id of the child thread that waited. Null if the primary thread made the
              # call. It can also be null in the response to your send-events request, for an
              # answer that the service did not apply. This event is in the primary thread's
              # stream.
              session_thread_id:,
              type: :"user.mcp_elicitation_response"
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  mcp_elicitation_id: String,
                  processed_at: T.nilable(Time),
                  response:
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationResponse::Variants,
                  sent_by:
                    T.nilable(
                      Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Variants
                    ),
                  session_thread_id: T.nilable(String),
                  type: Symbol
                }
              )
            end
            def to_hash
            end
          end
        end
      end
    end
  end
end
