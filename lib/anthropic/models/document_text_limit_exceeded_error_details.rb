# frozen_string_literal: true

module Anthropic
  module Models
    class DocumentTextLimitExceededErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute error_code
      #
      #   @return [Symbol, :document_text_limit_exceeded]
      required :error_code, const: :document_text_limit_exceeded

      # @!method initialize(error_code: :document_text_limit_exceeded)
      #   The request's PDFs hold too much text, or its cited documents and web search
      #   results could be split into too many sentences. Send less text.
      #
      #   @param error_code [Symbol, :document_text_limit_exceeded]
    end
  end
end
