# typed: strong

module Anthropic
  module Models
    class MediaProcessingFailedErrorDetails < Anthropic::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Anthropic::MediaProcessingFailedErrorDetails,
            Anthropic::Internal::AnyHash
          )
        end

      sig { returns(Symbol) }
      attr_accessor :error_code

      # The position of every image or document block you sent that failed with this
      # code, in the order you sent them, nested blocks included, such as
      # `messages.0.content.1`, or `messages.0.content.1.content.0` for a block in a
      # `tool_result` block.
      sig { returns(T::Array[String]) }
      attr_accessor :paths

      # The content of one or more images or documents in the request is corrupt, is not
      # the kind of file that the block takes, or cannot be rendered. Replace or remove
      # each block in `paths`, then retry. Token counting stops at the first PDF that
      # fails, and then lists only that block.
      sig do
        params(paths: T::Array[String], error_code: Symbol).returns(
          T.attached_class
        )
      end
      def self.new(
        # The position of every image or document block you sent that failed with this
        # code, in the order you sent them, nested blocks included, such as
        # `messages.0.content.1`, or `messages.0.content.1.content.0` for a block in a
        # `tool_result` block.
        paths:,
        error_code: :media_processing_failed
      )
      end

      sig { override.returns({ error_code: Symbol, paths: T::Array[String] }) }
      def to_hash
      end
    end
  end
end
