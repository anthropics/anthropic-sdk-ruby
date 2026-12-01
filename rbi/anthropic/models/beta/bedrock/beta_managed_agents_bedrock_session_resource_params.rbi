# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        # A resource for a session's sandbox on Amazon Bedrock. With any type but
        # `memory_store`, the session's agent must have the `read` tool enabled, or the
        # create-session request fails with a 400 error.
        module BetaManagedAgentsBedrockSessionResourceParams
          extend Anthropic::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Anthropic::Beta::BetaManagedAgentsMemoryStoreResourceParam,
                Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams,
                Anthropic::Beta::Bedrock::BetaManagedAgentsS3ObjectResourceParams,
                Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathResourceParams
              )
            end

          module Type
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResourceParams::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            MEMORY_STORE =
              T.let(
                :memory_store,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResourceParams::Type::TaggedSymbol
              )
            S3_MOUNT =
              T.let(
                :s3_mount,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResourceParams::Type::TaggedSymbol
              )
            S3_OBJECT =
              T.let(
                :s3_object,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResourceParams::Type::TaggedSymbol
              )
            SANDBOX_PATH =
              T.let(
                :sandbox_path,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResourceParams::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResourceParams::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResourceParams::Variants
              ]
            )
          end
          def self.variants
          end

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          sig do
            params(
              type:
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResourceParams::Type::OrSymbol,
              memory_store_id: String,
              access:
                T.nilable(
                  Anthropic::Beta::BetaManagedAgentsMemoryStoreResourceParam::Access::OrSymbol
                ),
              instructions: T.nilable(String),
              mount_as:
                Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams::MountAs::OrSymbol,
              mount_path: String,
              region: String,
              s3_uri: String,
              description: T.nilable(String),
              is_output: T.nilable(T::Boolean),
              path: String
            ).returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResourceParams::Variants
            )
          end
          def self.new(
            type:,
            # The memory store ID (memstore_...). Must belong to the caller's organization and
            # workspace.
            memory_store_id: nil,
            # Access mode for the mounted store. Defaults to read_write. read_only mounts the
            # store as a read-only filesystem.
            access: nil,
            # Per-attachment guidance for the agent on how to use this store. Rendered into
            # the memory section of the system prompt. Max 4096 chars.
            instructions: nil,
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
            mount_as: nil,
            # Where the folder is mounted in the sandbox: a path under `/mnt/` of letters,
            # digits, `.`, `_`, `-` and `/`, with no empty, "." or ".." segment and no
            # trailing `/`. Up to 1024 characters, and up to 255 characters in each segment. A
            # segment is the text between two `/`, or the text after the last `/`. Not
            # `/mnt/workspace` or anything under it.
            mount_path: nil,
            # AWS Region of the bucket, such as `us-east-1`.
            region: nil,
            # The S3 folder, as `s3://bucket/folder/` with one or more folder names. Up to
            # 1024 characters, with any `{session_id}` filled in. The bucket must be a general
            # purpose bucket. Use the bucket's name, not an access point alias. A folder name
            # can be the template variable `{session_id}`. Send those characters as written:
            # the service replaces them with the session's ID when the session is created.
            s3_uri: nil,
            # What the folder holds. Given to the model as context. Up to 1024 characters.
            description: nil,
            # Whether the agent writes finished work here. If true, the model is told to put
            # finished work there. Defaults to false, which null also selects. Needs
            # `mount_as` to be `read_write`.
            is_output: nil,
            # Absolute path of the folder or file. Up to 1024 printable ASCII characters, with
            # no ".." segment and no template variable.
            path: nil
          )
          end
        end
      end
    end
  end
end
