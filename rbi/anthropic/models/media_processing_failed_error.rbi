# typed: strong

module Anthropic
  module Models
    # The content of one or more images or documents in the request is corrupt, is not
    # the kind of file that the block takes, or cannot be rendered. Replace or remove
    # each block in `paths`, then retry. Token counting stops at the first PDF that
    # fails, and then lists only that block.
    class MediaProcessingFailedError < Anthropic::Errors::BadRequestError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::MediaProcessingFailedErrorDetails) }
      def details
      end
    end
  end
end
