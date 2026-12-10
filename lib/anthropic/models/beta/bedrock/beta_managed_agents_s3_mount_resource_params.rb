# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsS3MountResourceParams < Anthropic::Internal::Type::BaseModel
          # @!attribute mount_as
          #   The mode the folder is mounted in each time the sandbox starts. Required, so no
          #   folder starts writable unless you ask for it. In a `read_write` folder a tool
          #   can create, replace and delete files, but cannot append to or rename them. A
          #   save that appends, renames or changes a file in place fails and can leave the
          #   file empty, so a tool should build the file elsewhere and copy it in.
          #
          #   This is only the starting mode. Code in the sandbox may be able to mount the
          #   folder again in the other mode, and can call S3 directly as the execution role
          #   of the sandbox that `environment_id` names. That role is not the one in
          #   `execution_identity`. To keep a folder read-only, give the sandbox's execution
          #   role no write access to it.
          #
          #   In either mode, the sandbox's execution role must be able to list and read the
          #   folder. A folder that it can write but not read can mount while it is empty, and
          #   then fail at every start with `s3_access_denied_error` once it holds a file.
          #
          #   @return [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams::MountAs]
          required :mount_as,
                   enum: -> { Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams::MountAs }

          # @!attribute mount_path
          #   Where the folder is mounted in the sandbox: a path under `/mnt/` of letters,
          #   digits, `.`, `_`, `-` and `/`, with no empty, "." or ".." segment and no
          #   trailing `/`. Up to 1024 characters, and up to 255 characters in each segment. A
          #   segment is the text between two `/`, or the text after the last `/`. Not
          #   `/mnt/workspace` or anything under it.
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
          #   the service replaces them with the session's ID when the session is created.
          #
          #   @return [String]
          required :s3_uri, String

          # @!attribute type
          #
          #   @return [Symbol, :s3_mount]
          required :type, const: :s3_mount

          # @!attribute description
          #   What the folder holds. Given to the model as context. Up to 1024 characters.
          #
          #   @return [String, nil]
          optional :description, String, nil?: true

          # @!attribute instructions
          #   How the agent should use the folder. Given to the model as context. Up to 4096
          #   characters.
          #
          #   @return [String, nil]
          optional :instructions, String, nil?: true

          # @!attribute is_output
          #   Whether the agent writes finished work here. If true, the model is told to put
          #   finished work there. Defaults to false, which null also selects. Needs
          #   `mount_as` to be `read_write`.
          #
          #   @return [Boolean, nil]
          optional :is_output, Anthropic::Internal::Type::Boolean, nil?: true

          # @!method initialize(mount_as:, mount_path:, region:, s3_uri:, description: nil, instructions: nil, is_output: nil, type: :s3_mount)
          #   An S3 folder to mount into the session's sandbox. It is mounted each time the
          #   sandbox starts. S3 folders and files must be turned on for your account (ask
          #   your AWS contact), or the create-session request fails with a 400 error. The
          #   session's `environment_id` must name an AgentCore Runtime on platform version
          #   V2, or an endpoint of one, and that runtime's image must be able to mount S3
          #   folders (the Claude Managed Agents for Amazon Bedrock guide shows how to build
          #   one). Otherwise the create-session request fails with a 400 error, or every
          #   start of the sandbox fails with `s3_mount_error`. The session's agent must have
          #   the `read` tool enabled.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams} for
          #   more details.
          #
          #   @param mount_as [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams::MountAs] The mode the folder is mounted in each time the sandbox starts. Required, so no
          #
          #   @param mount_path [String] Where the folder is mounted in the sandbox: a path under `/mnt/` of letters, dig
          #
          #   @param region [String] AWS Region of the bucket, such as `us-east-1`.
          #
          #   @param s3_uri [String] The S3 folder, as `s3://bucket/folder/` with one or more folder names. Up to 102
          #
          #   @param description [String, nil] What the folder holds. Given to the model as context. Up to 1024 characters.
          #
          #   @param instructions [String, nil] How the agent should use the folder. Given to the model as context. Up to 4096 c
          #
          #   @param is_output [Boolean, nil] Whether the agent writes finished work here. If true, the model is told to put f
          #
          #   @param type [Symbol, :s3_mount]

          # The mode the folder is mounted in each time the sandbox starts. Required, so no
          # folder starts writable unless you ask for it. In a `read_write` folder a tool
          # can create, replace and delete files, but cannot append to or rename them. A
          # save that appends, renames or changes a file in place fails and can leave the
          # file empty, so a tool should build the file elsewhere and copy it in.
          #
          # This is only the starting mode. Code in the sandbox may be able to mount the
          # folder again in the other mode, and can call S3 directly as the execution role
          # of the sandbox that `environment_id` names. That role is not the one in
          # `execution_identity`. To keep a folder read-only, give the sandbox's execution
          # role no write access to it.
          #
          # In either mode, the sandbox's execution role must be able to list and read the
          # folder. A folder that it can write but not read can mount while it is empty, and
          # then fail at every start with `s3_access_denied_error` once it holds a file.
          #
          # @see Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams#mount_as
          module MountAs
            extend Anthropic::Internal::Type::Enum

            READ_WRITE = :read_write
            READ_ONLY = :read_only

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
