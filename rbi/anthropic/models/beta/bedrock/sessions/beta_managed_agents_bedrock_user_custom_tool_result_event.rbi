# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockUserCustomToolResultEvent < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent,
                  Anthropic::Internal::AnyHash
                )
              end

            # Unique identifier for this event.
            sig { returns(String) }
            attr_accessor :id

            # The id of the `agent.custom_tool_use` event this result corresponds to. A
            # `session.status_idle` event's `stop_reason.event_ids` field can also list the
            # id, but that event can come much later, or never.
            sig { returns(String) }
            attr_accessor :custom_tool_use_id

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

            # The result content returned by the tool.
            sig do
              returns(
                T.nilable(
                  T::Array[
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent::Content::Variants
                  ]
                )
              )
            end
            attr_reader :content

            sig do
              params(
                content:
                  T::Array[
                    T.any(
                      Anthropic::Beta::Sessions::BetaManagedAgentsTextBlock::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsImageBlock::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsDocumentBlock::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsSearchResultBlock::OrHash
                    )
                  ]
              ).void
            end
            attr_writer :content

            # Whether the tool execution resulted in an error.
            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :is_error

            sig { params(is_error: T::Boolean).void }
            attr_writer :is_error

            # Timestamp when this result was processed. Omitted while the event is queued.
            sig { returns(T.nilable(Time)) }
            attr_reader :processed_at

            sig { params(processed_at: Time).void }
            attr_writer :processed_at

            # Set by the server to the subagent thread this result was routed to. Omitted when
            # it was routed to the primary thread.
            sig { returns(T.nilable(String)) }
            attr_reader :session_thread_id

            sig { params(session_thread_id: String).void }
            attr_writer :session_thread_id

            # Event sent by the client providing the result of a custom tool execution.
            sig do
              params(
                id: String,
                custom_tool_use_id: String,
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
                  T::Array[
                    T.any(
                      Anthropic::Beta::Sessions::BetaManagedAgentsTextBlock::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsImageBlock::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsDocumentBlock::OrHash,
                      Anthropic::Beta::Sessions::BetaManagedAgentsSearchResultBlock::OrHash
                    )
                  ],
                is_error: T::Boolean,
                processed_at: Time,
                session_thread_id: String,
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Unique identifier for this event.
              id:,
              # The id of the `agent.custom_tool_use` event this result corresponds to. A
              # `session.status_idle` event's `stop_reason.event_ids` field can also list the
              # id, but that event can come much later, or never.
              custom_tool_use_id:,
              # The caller that sent this event. Null when no sender was recorded.
              sent_by:,
              # The result content returned by the tool.
              content: nil,
              # Whether the tool execution resulted in an error.
              is_error: nil,
              # Timestamp when this result was processed. Omitted while the event is queued.
              processed_at: nil,
              # Set by the server to the subagent thread this result was routed to. Omitted when
              # it was routed to the primary thread.
              session_thread_id: nil,
              type: :"user.custom_tool_result"
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  custom_tool_use_id: String,
                  sent_by:
                    T.nilable(
                      Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Variants
                    ),
                  type: Symbol,
                  content:
                    T::Array[
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent::Content::Variants
                    ],
                  is_error: T::Boolean,
                  processed_at: Time,
                  session_thread_id: String
                }
              )
            end
            def to_hash
            end

            # Content block in a tool result. Can be `text`, `image`, `document`, or
            # `search_result`.
            module Content
              extend Anthropic::Internal::Type::Union

              Variants =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Sessions::BetaManagedAgentsTextBlock,
                    Anthropic::Beta::Sessions::BetaManagedAgentsImageBlock,
                    Anthropic::Beta::Sessions::BetaManagedAgentsDocumentBlock,
                    Anthropic::Beta::Sessions::BetaManagedAgentsSearchResultBlock
                  )
                end

              module Type
                extend Anthropic::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent::Content::Type
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                TEXT =
                  T.let(
                    :text,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent::Content::Type::TaggedSymbol
                  )
                IMAGE =
                  T.let(
                    :image,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent::Content::Type::TaggedSymbol
                  )
                DOCUMENT =
                  T.let(
                    :document,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent::Content::Type::TaggedSymbol
                  )
                SEARCH_RESULT =
                  T.let(
                    :search_result,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent::Content::Type::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent::Content::Type::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent::Content::Variants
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
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent::Content::Type::OrSymbol,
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
                      ),
                      String
                    ),
                  context: T.nilable(String),
                  title: T.any(T.nilable(String), String),
                  citations:
                    Anthropic::Beta::Sessions::BetaManagedAgentsSearchResultCitations::OrHash,
                  content:
                    T::Array[
                      Anthropic::Beta::Sessions::BetaManagedAgentsSearchResultContent::OrHash
                    ]
                ).returns(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserCustomToolResultEvent::Content::Variants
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
                title: nil,
                # Citation settings for this search result.
                citations: nil,
                # Array of text content blocks from the search result.
                content: nil
              )
              end
            end
          end
        end
      end
    end
  end
end
