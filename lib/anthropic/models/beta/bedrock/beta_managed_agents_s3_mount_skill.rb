# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsS3MountSkill < Anthropic::Internal::Type::BaseModel
          # @!attribute mount_path
          #   Where the folder is mounted in the sandbox.
          #
          #   @return [String]
          required :mount_path, String

          # @!attribute region
          #   AWS Region of the bucket.
          #
          #   @return [String]
          required :region, String

          # @!attribute s3_uri
          #   The S3 folder, with exactly one trailing `/`. `{session_id}` is returned as
          #   written.
          #
          #   @return [String]
          required :s3_uri, String

          # @!attribute type
          #
          #   @return [Symbol, :s3_mount]
          required :type, const: :s3_mount

          # @!method initialize(mount_path:, region:, s3_uri:, type: :s3_mount)
          #   An S3 folder that contains skills, as returned in API responses.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountSkill} for more
          #   details.
          #
          #   @param mount_path [String] Where the folder is mounted in the sandbox.
          #
          #   @param region [String] AWS Region of the bucket.
          #
          #   @param s3_uri [String] The S3 folder, with exactly one trailing `/`. `{session_id}` is returned as writ
          #
          #   @param type [Symbol, :s3_mount]
        end
      end
    end
  end
end
