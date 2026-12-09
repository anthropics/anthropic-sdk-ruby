# frozen_string_literal: true

module Anthropic
  module Models
    # One or more images or documents in the request could not be downloaded from
    # their URLs, and trying again is not expected to help. Fix the URL of each block
    # in `paths`, send its content another way, or remove it, then retry.
    class MediaDownloadFailedError < Anthropic::Errors::BadRequestError
      # @!method error_code
      #   @return [Symbol, :media_download_failed]

      # @return [Anthropic::Models::MediaDownloadFailedErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::MediaDownloadFailedErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
