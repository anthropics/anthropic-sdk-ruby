# frozen_string_literal: true

module Anthropic
  module Models
    # The request's PDFs hold too much text, or its cited documents and web search
    # results could be split into too many sentences. Send less text.
    class DocumentTextLimitExceededError < Anthropic::Errors::BadRequestError
      # @!method error_code
      #   @return [Symbol, :document_text_limit_exceeded]

      # @return [Anthropic::Models::DocumentTextLimitExceededErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::DocumentTextLimitExceededErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
