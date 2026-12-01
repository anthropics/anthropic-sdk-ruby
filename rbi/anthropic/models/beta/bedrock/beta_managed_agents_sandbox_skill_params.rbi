# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        # A folder of skills for the session's sandbox. If the folder holds a `SKILL.md`
        # file, it is one skill. Otherwise, each direct subfolder that holds a `SKILL.md`
        # file is a skill. The model gets a list of the skills only if the session's agent
        # has the `bash` tool enabled. The service runs a fixed command in the sandbox to
        # make the list, and it never asks the client to confirm that command. If the
        # `bash` tool's permission policy is `auto`, the list can be missing. Only the
        # settings on the session's agent count, and they apply to every agent in that
        # agent's `multiagent` roster. The list can also be missing when the sandbox is
        # slow to start, or when those settings change to allow it only after the
        # session's first model request. Without the list of skills, the model gets only
        # the folder's path, and it must find the skills itself.
        module BetaManagedAgentsSandboxSkillParams
          extend Anthropic::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathSkillParams,
                Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountSkillParams
              )
            end

          module Type
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkillParams::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            SANDBOX_PATH =
              T.let(
                :sandbox_path,
                Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkillParams::Type::TaggedSymbol
              )
            S3_MOUNT =
              T.let(
                :s3_mount,
                Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkillParams::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkillParams::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkillParams::Variants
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
                Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkillParams::Type::OrSymbol,
              path: String,
              mount_path: String,
              region: String,
              s3_uri: String
            ).returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkillParams::Variants
            )
          end
          def self.new(
            type:,
            # Absolute path of the folder. Up to 1024 printable ASCII characters, with no ".."
            # segment and no template variable. Not `/mnt/memory` or anything under it,
            # because sessions write there.
            path: nil,
            # Where the folder is mounted in the sandbox: a path under `/mnt/` of letters,
            # digits, `.`, `_`, `-` and `/`, with no empty, "." or ".." segment and no
            # trailing `/`. Up to 1024 characters, and up to 255 characters in each segment. A
            # segment is the text between two `/`, or the text after the last `/`. Not
            # `/mnt/workspace`, `/mnt/memory`, or anything under either.
            mount_path: nil,
            # AWS Region of the bucket, such as `us-east-1`.
            region: nil,
            # The S3 folder, as `s3://bucket/folder/` with one or more folder names. Up to
            # 1024 characters, with any `{session_id}` filled in. The bucket must be a general
            # purpose bucket. Use the bucket's name, not an access point alias. A folder name
            # can be the template variable `{session_id}`. Send those characters as written:
            # the service replaces them with each session's own ID when that session is
            # created.
            s3_uri: nil
          )
          end
        end
      end
    end
  end
end
