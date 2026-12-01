# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        # A resource of a session's sandbox on Amazon Bedrock, as returned in API
        # responses.
        module BetaManagedAgentsBedrockSessionResource
          extend Anthropic::Internal::Type::Union

          discriminator :type

          # A memory store attached to an agent session on Amazon Bedrock. `name` and `description` are copied from the memory store when the session is created.
          variant :memory_store, -> { Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreResource }

          # An S3 folder mounted into the session's sandbox.
          variant :s3_mount, -> { Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResource }

          # One S3 object copied into the session's sandbox.
          variant :s3_object, -> { Anthropic::Beta::Bedrock::BetaManagedAgentsS3ObjectResource }

          # A folder or file that the session's sandbox already holds.
          variant :sandbox_path, -> { Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathResource }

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
          #   @return [Array(Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreResource, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountResource, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3ObjectResource, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathResource)]

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionResource} for
          # more details.
          #
          # @param type [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockSessionResource::Type, String]
          #
          # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
          #
          #   @option args [String] :id Unique identifier of the resource.
          #
          #   @option args [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreResource::Access] :access Access mode for the store. `read_write` if the request didn't set it.
          #
          #   @option args [Time] :created_at When the resource was created.
          #
          #   @option args [String, String, nil] :description Description of the memory store when the session was created. Empty string when
          #
          #   @option args [String, nil] :instructions Per-attachment guidance for the agent on how to use this store. Null if unset.
          #
          #   @option args [String] :memory_store_id ID of the attached memory store (`memstore_...`).
          #
          #   @option args [String] :name Display name of the memory store when the session was created.
          #
          #   @option args [Time] :updated_at When the resource was last updated.
          #
          #   @option args [Boolean] :is_output Whether the agent writes finished work here.
          #
          #   @option args [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountResource::MountAs] :mount_as The mode the folder is mounted in each time the sandbox starts, as set when the
          #
          #   @option args [String] :mount_path Where the folder is mounted in the sandbox.
          #
          #   @option args [String] :region AWS Region of the bucket.
          #
          #   @option args [String] :s3_uri The S3 folder, with `{session_id}` filled in and exactly one trailing `/`.
          #
          #   @option args [String] :path Absolute path of the folder or file.
          #
          # @raise [ArgumentError]
          # @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreResource, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountResource, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3ObjectResource, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathResource]
          def self.new(type:, **args)
            case type.to_sym
            when :memory_store
              Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreResource.new(**args)
            when :s3_mount
              Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResource.new(**args)
            when :s3_object
              Anthropic::Beta::Bedrock::BetaManagedAgentsS3ObjectResource.new(**args)
            when :sandbox_path
              Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathResource.new(**args)
            else
              raise ArgumentError, "unknown type: #{type}"
            end
          end
        end
      end
    end
  end
end
