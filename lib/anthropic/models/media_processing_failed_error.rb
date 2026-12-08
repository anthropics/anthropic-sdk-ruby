# frozen_string_literal: true

module Anthropic
  module Models
    # The content of one or more images or documents in the request is corrupt, is not
    # the kind of file that the block takes, or cannot be rendered. Replace or remove
    # each block in `paths`, then retry. Token counting stops at the first PDF that
    # fails, and then lists only that block.
    class MediaProcessingFailedError < Anthropic::Errors::BadRequestError
      # @!method error_code
      #   @return [Symbol, :media_processing_failed]

      # @return [Anthropic::Models::MediaProcessingFailedErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::MediaProcessingFailedErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
