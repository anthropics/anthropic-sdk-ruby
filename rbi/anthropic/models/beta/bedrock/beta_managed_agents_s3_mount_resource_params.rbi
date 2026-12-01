# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsS3MountResourceParams < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams,
                Anthropic::Internal::AnyHash
              )
            end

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
          sig do
            returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams::MountAs::OrSymbol
            )
          end
          attr_accessor :mount_as

          # Where the folder is mounted in the sandbox: a path under `/mnt/` of letters,
          # digits, `.`, `_`, `-` and `/`, with no empty, "." or ".." segment and no
          # trailing `/`. Up to 1024 characters, and up to 255 characters in each segment. A
          # segment is the text between two `/`, or the text after the last `/`. Not
          # `/mnt/workspace` or anything under it.
          sig { returns(String) }
          attr_accessor :mount_path

          # AWS Region of the bucket, such as `us-east-1`.
          sig { returns(String) }
          attr_accessor :region

          # The S3 folder, as `s3://bucket/folder/` with one or more folder names. Up to
          # 1024 characters, with any `{session_id}` filled in. The bucket must be a general
          # purpose bucket. Use the bucket's name, not an access point alias. A folder name
          # can be the template variable `{session_id}`. Send those characters as written:
          # the service replaces them with the session's ID when the session is created.
          sig { returns(String) }
          attr_accessor :s3_uri

          sig { returns(Symbol) }
          attr_accessor :type

          # What the folder holds. Given to the model as context. Up to 1024 characters.
          sig { returns(T.nilable(String)) }
          attr_accessor :description

          # How the agent should use the folder. Given to the model as context. Up to 4096
          # characters.
          sig { returns(T.nilable(String)) }
          attr_accessor :instructions

          # Whether the agent writes finished work here. If true, the model is told to put
          # finished work there. Defaults to false, which null also selects. Needs
          # `mount_as` to be `read_write`.
          sig { returns(T.nilable(T::Boolean)) }
          attr_accessor :is_output

          # An S3 folder to mount into the session's sandbox. It is mounted each time the
          # sandbox starts. S3 folders and files must be turned on for your account (ask
          # your AWS contact), or the create-session request fails with a 400 error. The
          # session's `environment_id` must name an AgentCore Runtime on platform version
          # V2, or an endpoint of one, and that runtime's image must be able to mount S3
          # folders (the Claude Managed Agents for Amazon Bedrock guide shows how to build
          # one). Otherwise the create-session request fails with a 400 error, or every
          # start of the sandbox fails with `s3_mount_error`. The session's agent must have
          # the `read` tool enabled.
          sig do
            params(
              mount_as:
                Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams::MountAs::OrSymbol,
              mount_path: String,
              region: String,
              s3_uri: String,
              description: T.nilable(String),
              instructions: T.nilable(String),
              is_output: T.nilable(T::Boolean),
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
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
            mount_as:,
            # Where the folder is mounted in the sandbox: a path under `/mnt/` of letters,
            # digits, `.`, `_`, `-` and `/`, with no empty, "." or ".." segment and no
            # trailing `/`. Up to 1024 characters, and up to 255 characters in each segment. A
            # segment is the text between two `/`, or the text after the last `/`. Not
            # `/mnt/workspace` or anything under it.
            mount_path:,
            # AWS Region of the bucket, such as `us-east-1`.
            region:,
            # The S3 folder, as `s3://bucket/folder/` with one or more folder names. Up to
            # 1024 characters, with any `{session_id}` filled in. The bucket must be a general
            # purpose bucket. Use the bucket's name, not an access point alias. A folder name
            # can be the template variable `{session_id}`. Send those characters as written:
            # the service replaces them with the session's ID when the session is created.
            s3_uri:,
            # What the folder holds. Given to the model as context. Up to 1024 characters.
            description: nil,
            # How the agent should use the folder. Given to the model as context. Up to 4096
            # characters.
            instructions: nil,
            # Whether the agent writes finished work here. If true, the model is told to put
            # finished work there. Defaults to false, which null also selects. Needs
            # `mount_as` to be `read_write`.
            is_output: nil,
            type: :s3_mount
          )
          end

          sig do
            override.returns(
              {
                mount_as:
                  Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams::MountAs::OrSymbol,
                mount_path: String,
                region: String,
                s3_uri: String,
                type: Symbol,
                description: T.nilable(String),
                instructions: T.nilable(String),
                is_output: T.nilable(T::Boolean)
              }
            )
          end
          def to_hash
          end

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
          module MountAs
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams::MountAs
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            READ_WRITE =
              T.let(
                :read_write,
                Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams::MountAs::TaggedSymbol
              )
            READ_ONLY =
              T.let(
                :read_only,
                Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams::MountAs::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams::MountAs::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end
      end
    end
  end
end
