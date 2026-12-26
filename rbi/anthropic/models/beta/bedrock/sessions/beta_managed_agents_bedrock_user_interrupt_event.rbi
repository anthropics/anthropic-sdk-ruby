# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockUserInterruptEvent < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserInterruptEvent,
                  Anthropic::Internal::AnyHash
                )
              end

            # Unique identifier for this event.
            sig { returns(String) }
            attr_accessor :id

            # The caller that sent this event. Null when no sender was recorded.
            sig do
              returns(
                T.nilable(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Variants
                )
              )
            end
            attr_accessor :sent_by

            sig { returns(Symbol) }
            attr_accessor :type

            # Timestamp when the interrupt was processed. Omitted while the event is queued.
            sig { returns(T.nilable(Time)) }
            attr_reader :processed_at

            sig { params(processed_at: Time).void }
            attr_writer :processed_at

            # If absent, interrupts every non-archived thread in a multiagent session (or the
            # primary alone in a single-agent session). If present, interrupts only the named
            # thread.
            sig { returns(T.nilable(String)) }
            attr_reader :session_thread_id

            sig { params(session_thread_id: String).void }
            attr_writer :session_thread_id

            # An interrupt event that pauses agent execution and returns control to the user.
            sig do
              params(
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
                processed_at: Time,
                session_thread_id: String,
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Unique identifier for this event.
              id:,
              # The caller that sent this event. Null when no sender was recorded.
              sent_by:,
              # Timestamp when the interrupt was processed. Omitted while the event is queued.
              processed_at: nil,
              # If absent, interrupts every non-archived thread in a multiagent session (or the
              # primary alone in a single-agent session). If present, interrupts only the named
              # thread.
              session_thread_id: nil,
              type: :"user.interrupt"
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  sent_by:
                    T.nilable(
                      Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Variants
                    ),
                  type: Symbol,
                  processed_at: Time,
                  session_thread_id: String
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
