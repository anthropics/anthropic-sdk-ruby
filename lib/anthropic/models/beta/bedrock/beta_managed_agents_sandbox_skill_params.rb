# frozen_string_literal: true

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

          discriminator :type

          # A folder in the session's sandbox that contains skills. The session's agent must have the `read` tool enabled.
          variant :sandbox_path, -> { Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathSkillParams }

          # An S3 folder that contains skills. It is mounted read-only at `mount_path` each time the session's sandbox starts. S3 folders and files must be turned on for your account (ask your AWS contact), or any request that names this entry fails with a 400 error. The session's `environment_id` must name an AgentCore Runtime on platform version V2, or an endpoint of one, and that runtime's image must be able to mount S3 folders (the Claude Managed Agents for Amazon Bedrock guide shows how to build one). Otherwise the create-session request fails with a 400 error, or every start of the sandbox fails with `s3_mount_error`. The session's agent must have the `read` tool enabled. The runtime's execution role must be able to list and read the folder. That role is not the one in `execution_identity`.
          variant :s3_mount, -> { Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountSkillParams }

          module Type
            extend Anthropic::Internal::Type::Enum

            SANDBOX_PATH = :sandbox_path
            S3_MOUNT = :s3_mount

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @!method self.variants
          #   @return [Array(Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathSkillParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountSkillParams)]

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxSkillParams} for more
          # details.
          #
          # @param type [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxSkillParams::Type, String]
          #
          # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
          #
          #   @option args [String] :path Absolute path of the folder. Up to 1024 printable ASCII characters, with no ".."
          #
          #   @option args [String] :mount_path Where the folder is mounted in the sandbox: a path under `/mnt/` of letters, dig
          #
          #   @option args [String] :region AWS Region of the bucket, such as `us-east-1`.
          #
          #   @option args [String] :s3_uri The S3 folder, as `s3://bucket/folder/` with one or more folder names. Up to 102
          #
          # @raise [ArgumentError]
          # @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathSkillParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountSkillParams]
          def self.new(type:, **args)
            case type.to_sym
            when :sandbox_path
              Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathSkillParams.new(**args)
            when :s3_mount
              Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountSkillParams.new(**args)
            else
              raise ArgumentError, "unknown type: #{type}"
            end
          end
        end
      end
    end
  end
end
