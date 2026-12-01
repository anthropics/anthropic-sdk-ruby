# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsS3ObjectResource < Anthropic::Internal::Type::BaseModel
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
          #   What the file holds. Null if unset.
          #
          #   @return [String, nil]
          required :description, String, nil?: true

          # @!attribute instructions
          #   How the agent should use the file. Null if unset.
          #
          #   @return [String, nil]
          required :instructions, String, nil?: true

          # @!attribute mount_path
          #   Full path of the copied file in the sandbox.
          #
          #   @return [String]
          required :mount_path, String

          # @!attribute region
          #   AWS Region of the bucket.
          #
          #   @return [String]
          required :region, String

          # @!attribute s3_uri
          #   The S3 object, with `{session_id}` filled in.
          #
          #   @return [String]
          required :s3_uri, String

          # @!attribute type
          #
          #   @return [Symbol, :s3_object]
          required :type, const: :s3_object

          # @!attribute updated_at
          #   When the resource was last updated.
          #
          #   @return [Time]
          required :updated_at, Time

          # @!method initialize(id:, created_at:, description:, instructions:, mount_path:, region:, s3_uri:, updated_at:, type: :s3_object)
          #   One S3 object copied into the session's sandbox.
          #
          #   @param id [String] Unique identifier of the resource.
          #
          #   @param created_at [Time] When the resource was created.
          #
          #   @param description [String, nil] What the file holds. Null if unset.
          #
          #   @param instructions [String, nil] How the agent should use the file. Null if unset.
          #
          #   @param mount_path [String] Full path of the copied file in the sandbox.
          #
          #   @param region [String] AWS Region of the bucket.
          #
          #   @param s3_uri [String] The S3 object, with `{session_id}` filled in.
          #
          #   @param updated_at [Time] When the resource was last updated.
          #
          #   @param type [Symbol, :s3_object]
        end
      end
    end
  end
end
