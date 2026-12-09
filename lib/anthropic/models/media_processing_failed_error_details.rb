# frozen_string_literal: true

module Anthropic
  module Models
    class MediaProcessingFailedErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute error_code
      #
      #   @return [Symbol, :media_processing_failed]
      required :error_code, const: :media_processing_failed

      # @!attribute paths
      #   The position of every image or document block you sent that failed with this
      #   code, in the order you sent them, nested blocks included, such as
      #   `messages.0.content.1`, or `messages.0.content.1.content.0` for a block in a
      #   `tool_result` block.
      #
      #   @return [Array<String>]
      required :paths, Anthropic::Internal::Type::ArrayOf[String]

      # @!method initialize(paths:, error_code: :media_processing_failed)
      #   The content of one or more images or documents in the request is corrupt, is not
      #   the kind of file that the block takes, or cannot be rendered. Replace or remove
      #   each block in `paths`, then retry. Token counting stops at the first PDF that
      #   fails, and then lists only that block.
      #
      #   Some parameter documentations has been truncated, see
      #   {Anthropic::Models::MediaProcessingFailedErrorDetails} for more details.
      #
      #   @param paths [Array<String>] The position of every image or document block you sent that failed with this cod
      #
      #   @param error_code [Symbol, :media_processing_failed]
    end
  end
end
