# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockDocumentBlock < Anthropic::Internal::Type::BaseModel
            # @!attribute source
            #   The source of the document data.
            #
            #   @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsBase64DocumentSource, Anthropic::Models::Beta::Sessions::BetaManagedAgentsPlainTextDocumentSource]
            required :source,
                     union: -> { Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockDocumentSource }

            # @!attribute type
            #
            #   @return [Symbol, :document]
            required :type, const: :document

            # @!attribute context
            #   Additional context about the document for the model.
            #
            #   @return [String, nil]
            optional :context, String, nil?: true

            # @!attribute title
            #   The title of the document.
            #
            #   @return [String, nil]
            optional :title, String, nil?: true

            # @!method initialize(source:, context: nil, title: nil, type: :document)
            #   Document content, specified directly as base64 data or as text. Amazon Bedrock
            #   does not take a document by URL or by file ID. A base64 document must be a PDF,
            #   with `media_type` set to `application/pdf`.
            #
            #   @param source [Anthropic::Models::Beta::Sessions::BetaManagedAgentsBase64DocumentSource, Anthropic::Models::Beta::Sessions::BetaManagedAgentsPlainTextDocumentSource] The source of the document data.
            #
            #   @param context [String, nil] Additional context about the document for the model.
            #
            #   @param title [String, nil] The title of the document.
            #
            #   @param type [Symbol, :document]
          end
        end
      end
    end
  end
end
