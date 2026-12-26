# typed: strong

module Anthropic
  module Models
    class MediaDownloadFailedErrorDetails < Anthropic::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Anthropic::MediaDownloadFailedErrorDetails,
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

      # One or more images or documents in the request could not be downloaded from
      # their URLs, and trying again is not expected to help. Fix the URL of each block
      # in `paths`, send its content another way, or remove it, then retry.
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
        error_code: :media_download_failed
      )
      end

      sig { override.returns({ error_code: Symbol, paths: T::Array[String] }) }
      def to_hash
      end
    end
  end
end
