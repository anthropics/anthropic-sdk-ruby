# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsS3MountSkillParams < Anthropic::Internal::Type::BaseModel
          # @!attribute mount_path
          #   Where the folder is mounted in the sandbox: a path under `/mnt/` of letters,
          #   digits, `.`, `_`, `-` and `/`, with no empty, "." or ".." segment and no
          #   trailing `/`. Up to 1024 characters, and up to 255 characters in each segment. A
          #   segment is the text between two `/`, or the text after the last `/`. Not
          #   `/mnt/workspace`, `/mnt/memory`, or anything under either.
          #
          #   @return [String]
          required :mount_path, String

          # @!attribute region
          #   AWS Region of the bucket, such as `us-east-1`.
          #
          #   @return [String]
          required :region, String

          # @!attribute s3_uri
          #   The S3 folder, as `s3://bucket/folder/` with one or more folder names. Up to
          #   1024 characters, with any `{session_id}` filled in. The bucket must be a general
          #   purpose bucket. Use the bucket's name, not an access point alias. A folder name
          #   can be the template variable `{session_id}`. Send those characters as written:
          #   the service replaces them with each session's own ID when that session is
          #   created.
          #
          #   @return [String]
          required :s3_uri, String

          # @!attribute type
          #
          #   @return [Symbol, :s3_mount]
          required :type, const: :s3_mount

          # @!method initialize(mount_path:, region:, s3_uri:, type: :s3_mount)
          #   An S3 folder that contains skills. It is mounted read-only at `mount_path` each
          #   time the session's sandbox starts. S3 folders and files must be turned on for
          #   your account (ask your AWS contact), or any request that names this entry fails
          #   with a 400 error. The session's `environment_id` must name an AgentCore Runtime
          #   on platform version V2, or an endpoint of one, and that runtime's image must be
          #   able to mount S3 folders (the Claude Managed Agents for Amazon Bedrock guide
          #   shows how to build one). Otherwise the create-session request fails with a 400
          #   error, or every start of the sandbox fails with `s3_mount_error`. The session's
          #   agent must have the `read` tool enabled. The runtime's execution role must be
          #   able to list and read the folder. That role is not the one in
          #   `execution_identity`.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountSkillParams} for more
          #   details.
          #
          #   @param mount_path [String] Where the folder is mounted in the sandbox: a path under `/mnt/` of letters, dig
          #
          #   @param region [String] AWS Region of the bucket, such as `us-east-1`.
          #
          #   @param s3_uri [String] The S3 folder, as `s3://bucket/folder/` with one or more folder names. Up to 102
          #
          #   @param type [Symbol, :s3_mount]
        end
      end
    end
  end
end
