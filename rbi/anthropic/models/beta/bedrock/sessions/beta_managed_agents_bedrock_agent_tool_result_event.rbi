# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockAgentToolResultEvent < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentToolResultEvent,
                  Anthropic::Internal::AnyHash
                )
              end

            # Unique identifier for this event.
            sig { returns(String) }
            attr_accessor :id

            # The result content returned by the tool.
            sig do
              returns(
                T::Array[
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentToolResultEvent::Content::Variants
                ]
              )
            end
            attr_accessor :content

            # Whether the tool execution resulted in an error.
            sig { returns(T::Boolean) }
            attr_accessor :is_error

            # Timestamp when this event was processed. Null while the result is queued.
            sig { returns(T.nilable(Time)) }
            attr_accessor :processed_at

            # The id of the `agent.tool_use` event this result corresponds to.
            sig { returns(String) }
            attr_accessor :tool_use_id

            sig { returns(Symbol) }
            attr_accessor :type

            # The result of a tool call that the service ran or ended itself, such as a memory
            # tool call, or a built-in tool call that was interrupted or denied. A call that
            # goes to the sandbox normally gets a `user.tool_result` event instead, even when
            # the sandbox does not start or stops answering. Clients cannot send either event.
            sig do
              params(
                id: String,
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
                processed_at: T.nilable(Time),
                tool_use_id: String,
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Unique identifier for this event.
              id:,
              # The result content returned by the tool.
              content:,
              # Whether the tool execution resulted in an error.
              is_error:,
              # Timestamp when this event was processed. Null while the result is queued.
              processed_at:,
              # The id of the `agent.tool_use` event this result corresponds to.
              tool_use_id:,
              type: :"agent.tool_result"
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  content:
                    T::Array[
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentToolResultEvent::Content::Variants
                    ],
                  is_error: T::Boolean,
                  processed_at: T.nilable(Time),
                  tool_use_id: String,
                  type: Symbol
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
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentToolResultEvent::Content::Type
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                TEXT =
                  T.let(
                    :text,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentToolResultEvent::Content::Type::TaggedSymbol
                  )
                IMAGE =
                  T.let(
                    :image,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentToolResultEvent::Content::Type::TaggedSymbol
                  )
                DOCUMENT =
                  T.let(
                    :document,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentToolResultEvent::Content::Type::TaggedSymbol
                  )
                SEARCH_RESULT =
                  T.let(
                    :search_result,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentToolResultEvent::Content::Type::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentToolResultEvent::Content::Type::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentToolResultEvent::Content::Variants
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
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentToolResultEvent::Content::Type::OrSymbol,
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
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentToolResultEvent::Content::Variants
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
