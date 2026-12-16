# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockUserMessageEvent < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent,
                  Anthropic::Internal::AnyHash
                )
              end

            # Unique identifier for this event.
            sig { returns(String) }
            attr_accessor :id

            # Array of content blocks comprising the user message.
            sig do
              returns(
                T::Array[
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent::Content::Variants
                ]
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

            # Timestamp when the agent finished processing this message. Omitted while the
            # event is queued.
            sig { returns(T.nilable(Time)) }
            attr_reader :processed_at

            sig { params(processed_at: Time).void }
            attr_writer :processed_at

            # A user message event in the session conversation.
            sig do
              params(
                id: String,
                content:
                  T::Array[
                    T.any(
                      Anthropic::Beta::Sessions::BetaManagedAgentsTextBlock::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsImageBlock::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsDocumentBlock::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsRedactedBlock::OrHash
                    )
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
              # Array of content blocks comprising the user message.
              content:,
              # The caller that sent this event. Null when no sender was recorded.
              sent_by:,
              # Timestamp when the agent finished processing this message. Omitted while the
              # event is queued.
              processed_at: nil,
              type: :"user.message"
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  content:
                    T::Array[
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent::Content::Variants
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

            # Content block in a user message. Can be `text`, `image`, or `document`.
            module Content
              extend Anthropic::Internal::Type::Union

              Variants =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Sessions::BetaManagedAgentsTextBlock,
                    Anthropic::Beta::Sessions::BetaManagedAgentsImageBlock,
                    Anthropic::Beta::Sessions::BetaManagedAgentsDocumentBlock,
                    Anthropic::Beta::Sessions::BetaManagedAgentsRedactedBlock
                  )
                end

              module Type
                extend Anthropic::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent::Content::Type
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                TEXT =
                  T.let(
                    :text,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent::Content::Type::TaggedSymbol
                  )
                IMAGE =
                  T.let(
                    :image,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent::Content::Type::TaggedSymbol
                  )
                DOCUMENT =
                  T.let(
                    :document,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent::Content::Type::TaggedSymbol
                  )
                REDACTED =
                  T.let(
                    :redacted,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent::Content::Type::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent::Content::Type::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent::Content::Variants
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
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent::Content::Type::OrSymbol,
                  text: String,
                  source:
                    T.any(
                      T.any(
                        Anthropic::Beta::Sessions::BetaManagedAgentsBase64ImageSource::OrHash,
                        Anthropic::Beta::Sessions::BetaManagedAgentsURLImageSource::OrHash,
                        Anthropic::Beta::Sessions::BetaManagedAgentsFileImageSource::OrHash
                      ),
                      T.any(
                        Anthropic::Beta::Sessions::BetaManagedAgentsBase64DocumentSource::OrHash,
                        Anthropic::Beta::Sessions::BetaManagedAgentsPlainTextDocumentSource::OrHash,
                        Anthropic::Beta::Sessions::BetaManagedAgentsURLDocumentSource::OrHash,
                        Anthropic::Beta::Sessions::BetaManagedAgentsFileDocumentSource::OrHash
                      )
                    ),
                  context: T.nilable(String),
                  title: T.nilable(String)
                ).returns(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserMessageEvent::Content::Variants
                )
              end
              def self.new(
                type:,
                # The text content.
                text: nil,
                # The source of the image data.
                source: nil,
                # Additional context about the document for the model.
                context: nil,
                # The title of the document.
                title: nil
              )
              end
            end
          end
        end
      end
    end
  end
end
