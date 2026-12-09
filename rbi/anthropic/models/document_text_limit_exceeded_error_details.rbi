# typed: strong

module Anthropic
  module Models
    class DocumentTextLimitExceededErrorDetails < Anthropic::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Anthropic::DocumentTextLimitExceededErrorDetails,
            Anthropic::Internal::AnyHash
          )
        end

      sig { returns(Symbol) }
      attr_accessor :error_code

      # The request's PDFs hold too much text, or its cited documents and web search
      # results could be split into too many sentences. Send less text.
      sig { params(error_code: Symbol).returns(T.attached_class) }
      def self.new(error_code: :document_text_limit_exceeded)
      end

      sig { override.returns({ error_code: Symbol }) }
      def to_hash
      end
    end
  end
end
