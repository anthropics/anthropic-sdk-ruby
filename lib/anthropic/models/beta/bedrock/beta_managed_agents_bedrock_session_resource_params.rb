# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        # A resource for a session's sandbox on Amazon Bedrock. With any type but
        # `memory_store`, the session's agent must have the `read` tool enabled, or the
        # create-session request fails with a 400 error.
        module BetaManagedAgentsBedrockSessionResourceParams
          extend Anthropic::Internal::Type::Union

          discriminator :type

          # Parameters for attaching a memory store to an agent session.
          variant :memory_store, -> { Anthropic::Beta::BetaManagedAgentsMemoryStoreResourceParam }

          # An S3 folder to mount into the session's sandbox. It is mounted each time the sandbox starts. S3 folders and files must be turned on for your account (ask your AWS contact), or the create-session request fails with a 400 error. The session's `environment_id` must name an AgentCore Runtime on platform version V2, or an endpoint of one, and that runtime's image must be able to mount S3 folders (the Claude Managed Agents for Amazon Bedrock guide shows how to build one). Otherwise the create-session request fails with a 400 error, or every start of the sandbox fails with `s3_mount_error`. The session's agent must have the `read` tool enabled.
          variant :s3_mount, -> { Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams }

          # One S3 object to copy into the session's sandbox. It is copied when the sandbox first starts, and again at a later start only if the copy is gone. To keep a changed file, have the agent save it in an `s3_mount` folder mounted `read_write`. An object can be up to 100 MB, and the objects of one session up to 250 MB in all, where 1 MB is 1,000,000 bytes. S3 folders and files must be turned on for your account (ask your AWS contact), or the create-session request fails with a 400 error. The session's `environment_id` must name an AgentCore Runtime on platform version V2, or an endpoint of one, and that runtime's image must be able to mount S3 folders (the Claude Managed Agents for Amazon Bedrock guide shows how to build one). Otherwise the create-session request fails with a 400 error, or every start of the sandbox fails with `s3_copy_error`. The session's agent must have the `read` tool enabled. The runtime's execution role must be able to read the object. That role is not the one in `execution_identity`.
          variant :s3_object, -> { Anthropic::Beta::Bedrock::BetaManagedAgentsS3ObjectResourceParams }

          # A folder or file that the session's sandbox already holds. Nothing is mounted, and the path is not checked to exist. The session's agent must have the `read` tool enabled.
          variant :sandbox_path, -> { Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathResourceParams }

          module Type
            extend Anthropic::Internal::Type::Enum

            MEMORY_STORE = :memory_store
            S3_MOUNT = :s3_mount
            S3_OBJECT = :s3_object
            SANDBOX_PATH = :sandbox_path

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @!method self.variants
          #   @return [Array(Anthropic::Models::Beta::BetaManagedAgentsMemoryStoreResourceParam, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3ObjectResourceParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathResourceParams)]

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionResourceParams}
          # for more details.
          #
          # @param type [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionResourceParams::Type, String]
          #
          # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
          #
          #   @option args [String] :memory_store_id The memory store ID (memstore_...). Must belong to the caller's organization and
          #
          #   @option args [Symbol, Anthropic::Models::Beta::BetaManagedAgentsMemoryStoreResourceParam::Access, nil] :access Access mode for the mounted store. Defaults to read_write. read_only mounts the
          #
          #   @option args [String, nil] :instructions Per-attachment guidance for the agent on how to use this store. Rendered into th
          #
          #   @option args [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams::MountAs] :mount_as The mode the folder is mounted in each time the sandbox starts. Required, so no
          #
          #   @option args [String] :mount_path Where the folder is mounted in the sandbox: a path under `/mnt/` of letters, dig
          #
          #   @option args [String] :region AWS Region of the bucket, such as `us-east-1`.
          #
          #   @option args [String] :s3_uri The S3 folder, as `s3://bucket/folder/` with one or more folder names. Up to 102
          #
          #   @option args [String, nil] :description What the folder holds. Given to the model as context. Up to 1024 characters.
          #
          #   @option args [Boolean, nil] :is_output Whether the agent writes finished work here. If true, the model is told to put f
          #
          #   @option args [String] :path Absolute path of the folder or file. Up to 1024 printable ASCII characters, with
          #
          # @raise [ArgumentError]
          # @return [Anthropic::Models::Beta::BetaManagedAgentsMemoryStoreResourceParam, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3ObjectResourceParams, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathResourceParams]
          def self.new(type:, **args)
            case type.to_sym
            when :memory_store
              Anthropic::Beta::BetaManagedAgentsMemoryStoreResourceParam.new(**args)
            when :s3_mount
              Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResourceParams.new(**args)
            when :s3_object
              Anthropic::Beta::Bedrock::BetaManagedAgentsS3ObjectResourceParams.new(**args)
            when :sandbox_path
              Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathResourceParams.new(**args)
            else
              raise ArgumentError, "unknown type: #{type}"
            end
          end
        end
      end
    end
  end
end
