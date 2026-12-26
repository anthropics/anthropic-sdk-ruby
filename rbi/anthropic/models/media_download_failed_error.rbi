# typed: strong

module Anthropic
  module Models
    # One or more images or documents in the request could not be downloaded from
    # their URLs, and trying again is not expected to help. Fix the URL of each block
    # in `paths`, send its content another way, or remove it, then retry.
    class MediaDownloadFailedError < Anthropic::Errors::BadRequestError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::MediaDownloadFailedErrorDetails) }
      def details
      end
    end
  end
end
