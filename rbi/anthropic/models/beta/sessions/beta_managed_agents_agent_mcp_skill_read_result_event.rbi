# typed: strong

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsAgentMCPSkillReadResultEvent < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadResultEvent,
                Anthropic::Internal::AnyHash
              )
            end

          # Unique identifier for this event.
          sig { returns(String) }
          attr_accessor :id

          # What the model received from the read, or why the read failed or was denied.
          sig do
            returns(
              T::Array[
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadResultEvent::Content::Variants
              ]
            )
          end
          attr_accessor :content

          # True if the read failed or was denied.
          sig { returns(T::Boolean) }
          attr_accessor :is_error

          # The id of the `agent.mcp_skill_read` event this result corresponds to.
          sig { returns(String) }
          attr_accessor :mcp_skill_read_id

          # Timestamp when this event was processed.
          sig { returns(Time) }
          attr_accessor :processed_at

          sig { returns(Symbol) }
          attr_accessor :type

          # Event representing the result of reading one file of a skill from an MCP server.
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
              mcp_skill_read_id: String,
              processed_at: Time,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Unique identifier for this event.
            id:,
            # What the model received from the read, or why the read failed or was denied.
            content:,
            # True if the read failed or was denied.
            is_error:,
            # The id of the `agent.mcp_skill_read` event this result corresponds to.
            mcp_skill_read_id:,
            # Timestamp when this event was processed.
            processed_at:,
            type: :"agent.mcp_skill_read_result"
          )
          end

          sig do
            override.returns(
              {
                id: String,
                content:
                  T::Array[
                    Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadResultEvent::Content::Variants
                  ],
                is_error: T::Boolean,
                mcp_skill_read_id: String,
                processed_at: Time,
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
                    Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadResultEvent::Content::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              TEXT =
                T.let(
                  :text,
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadResultEvent::Content::Type::TaggedSymbol
                )
              IMAGE =
                T.let(
                  :image,
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadResultEvent::Content::Type::TaggedSymbol
                )
              DOCUMENT =
                T.let(
                  :document,
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadResultEvent::Content::Type::TaggedSymbol
                )
              SEARCH_RESULT =
                T.let(
                  :search_result,
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadResultEvent::Content::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadResultEvent::Content::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadResultEvent::Content::Variants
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
                  Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadResultEvent::Content::Type::OrSymbol,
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
                Anthropic::Beta::Sessions::BetaManagedAgentsAgentMCPSkillReadResultEvent::Content::Variants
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
