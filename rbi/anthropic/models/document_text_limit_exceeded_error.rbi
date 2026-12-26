# typed: strong

module Anthropic
  module Models
    # The request's PDFs hold too much text, or its cited documents and web search
    # results could be split into too many sentences. Send less text.
    class DocumentTextLimitExceededError < Anthropic::Errors::BadRequestError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::DocumentTextLimitExceededErrorDetails) }
      def details
      end
    end
  end
end
