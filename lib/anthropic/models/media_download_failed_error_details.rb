# frozen_string_literal: true

module Anthropic
  module Models
    class MediaDownloadFailedErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute error_code
      #
      #   @return [Symbol, :media_download_failed]
      required :error_code, const: :media_download_failed

      # @!attribute paths
      #   The position of every image or document block you sent that failed with this
      #   code, in the order you sent them, nested blocks included, such as
      #   `messages.0.content.1`, or `messages.0.content.1.content.0` for a block in a
      #   `tool_result` block.
      #
      #   @return [Array<String>]
      required :paths, Anthropic::Internal::Type::ArrayOf[String]

      # @!method initialize(paths:, error_code: :media_download_failed)
      #   One or more images or documents in the request could not be downloaded from
      #   their URLs, and trying again is not expected to help. Fix the URL of each block
      #   in `paths`, send its content another way, or remove it, then retry.
      #
      #   Some parameter documentations has been truncated, see
      #   {Anthropic::Models::MediaDownloadFailedErrorDetails} for more details.
      #
      #   @param paths [Array<String>] The position of every image or document block you sent that failed with this cod
      #
      #   @param error_code [Symbol, :media_download_failed]
    end
  end
end
