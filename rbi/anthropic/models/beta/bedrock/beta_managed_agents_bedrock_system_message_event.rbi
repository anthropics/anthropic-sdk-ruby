# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockSystemMessageEvent < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSystemMessageEvent,
                Anthropic::Internal::AnyHash
              )
            end

          # Unique identifier for this event.
          sig { returns(String) }
          attr_accessor :id

          # System content blocks. Text-only.
          sig do
            returns(
              T::Array[Anthropic::Beta::BetaManagedAgentsSystemContentBlock]
            )
          end
          attr_accessor :content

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

          # Timestamp when this system message was processed. Omitted while the event is
          # queued.
          sig { returns(T.nilable(Time)) }
          attr_reader :processed_at

          sig { params(processed_at: Time).void }
          attr_writer :processed_at

          # A mid-conversation system message event. Carries system-role content that is
          # appended to the session as a `role: "system"` turn.
          sig do
            params(
              id: String,
              content:
                T::Array[
                  Anthropic::Beta::BetaManagedAgentsSystemContentBlock::OrHash
                ],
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
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Unique identifier for this event.
            id:,
            # System content blocks. Text-only.
            content:,
            # The caller that sent this event. Null when no sender was recorded.
            sent_by:,
            # Timestamp when this system message was processed. Omitted while the event is
            # queued.
            processed_at: nil,
            type: :"system.message"
          )
          end

          sig do
            override.returns(
              {
                id: String,
                content:
                  T::Array[
                    Anthropic::Beta::BetaManagedAgentsSystemContentBlock
                  ],
                sent_by:
                  T.nilable(
                    Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Variants
                  ),
                type: Symbol,
                processed_at: Time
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
