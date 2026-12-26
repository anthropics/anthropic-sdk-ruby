# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsS3MountResource < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   Unique identifier of the resource.
          #
          #   @return [String]
          required :id, String

          # @!attribute created_at
          #   When the resource was created.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute description
          #   What the folder holds. Null if unset.
          #
          #   @return [String, nil]
          required :description, String, nil?: true

          # @!attribute instructions
          #   How the agent should use the folder. Null if unset.
          #
          #   @return [String, nil]
          required :instructions, String, nil?: true

          # @!attribute is_output
          #   Whether the agent writes finished work here.
          #
          #   @return [Boolean]
          required :is_output, Anthropic::Internal::Type::Boolean

          # @!attribute mount_as
          #   The mode the folder is mounted in each time the sandbox starts, as set when the
          #   session was created. It does not report the folder's current mode.
          #
          #   @return [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountResource::MountAs]
          required :mount_as, enum: -> { Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResource::MountAs }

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
          #   The S3 folder, with `{session_id}` filled in and exactly one trailing `/`.
          #
          #   @return [String]
          required :s3_uri, String

          # @!attribute type
          #
          #   @return [Symbol, :s3_mount]
          required :type, const: :s3_mount

          # @!attribute updated_at
          #   When the resource was last updated.
          #
          #   @return [Time]
          required :updated_at, Time

          # @!method initialize(id:, created_at:, description:, instructions:, is_output:, mount_as:, mount_path:, region:, s3_uri:, updated_at:, type: :s3_mount)
          #   An S3 folder mounted into the session's sandbox.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountResource} for more
          #   details.
          #
          #   @param id [String] Unique identifier of the resource.
          #
          #   @param created_at [Time] When the resource was created.
          #
          #   @param description [String, nil] What the folder holds. Null if unset.
          #
          #   @param instructions [String, nil] How the agent should use the folder. Null if unset.
          #
          #   @param is_output [Boolean] Whether the agent writes finished work here.
          #
          #   @param mount_as [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountResource::MountAs] The mode the folder is mounted in each time the sandbox starts, as set when the…
          #
          #   @param mount_path [String] Where the folder is mounted in the sandbox.
          #
          #   @param region [String] AWS Region of the bucket.
          #
          #   @param s3_uri [String] The S3 folder, with `{session_id}` filled in and exactly one trailing `/`.
          #
          #   @param updated_at [Time] When the resource was last updated.
          #
          #   @param type [Symbol, :s3_mount]

          # The mode the folder is mounted in each time the sandbox starts, as set when the
          # session was created. It does not report the folder's current mode.
          #
          # @see Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountResource#mount_as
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
