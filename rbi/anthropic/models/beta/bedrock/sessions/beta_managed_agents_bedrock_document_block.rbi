# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockDocumentBlock < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockDocumentBlock,
                  Anthropic::Internal::AnyHash
                )
              end

            # The source of the document data.
            sig do
              returns(
                T.any(
                  Anthropic::Beta::Sessions::BetaManagedAgentsBase64DocumentSource,
                  Anthropic::Beta::Sessions::BetaManagedAgentsPlainTextDocumentSource
                )
              )
            end
            attr_accessor :source

            sig { returns(Symbol) }
            attr_accessor :type

            # Additional context about the document for the model.
            sig { returns(T.nilable(String)) }
            attr_accessor :context

            # The title of the document.
            sig { returns(T.nilable(String)) }
            attr_accessor :title

            # Document content, specified directly as base64 data or as text. Amazon Bedrock
            # does not take a document by URL or by file ID. A base64 document must be a PDF,
            # with `media_type` set to `application/pdf`.
            sig do
              params(
                source:
                  T.any(
                    Anthropic::Beta::Sessions::BetaManagedAgentsBase64DocumentSource::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsPlainTextDocumentSource::OrHash
                  ),
                context: T.nilable(String),
                title: T.nilable(String),
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # The source of the document data.
              source:,
              # Additional context about the document for the model.
              context: nil,
              # The title of the document.
              title: nil,
              type: :document
            )
            end

            sig do
              override.returns(
                {
                  source:
                    T.any(
                      Anthropic::Beta::Sessions::BetaManagedAgentsBase64DocumentSource,
                      Anthropic::Beta::Sessions::BetaManagedAgentsPlainTextDocumentSource
                    ),
                  type: Symbol,
                  context: T.nilable(String),
                  title: T.nilable(String)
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
