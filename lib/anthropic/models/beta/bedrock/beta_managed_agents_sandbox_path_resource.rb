# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsSandboxPathResource < Anthropic::Internal::Type::BaseModel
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
          #   What the path holds. Null if unset.
          #
          #   @return [String, nil]
          required :description, String, nil?: true

          # @!attribute instructions
          #   How the agent should use the path. Null if unset.
          #
          #   @return [String, nil]
          required :instructions, String, nil?: true

          # @!attribute is_output
          #   Whether the agent writes finished work here.
          #
          #   @return [Boolean]
          required :is_output, Anthropic::Internal::Type::Boolean

          # @!attribute path
          #   Absolute path of the folder or file.
          #
          #   @return [String]
          required :path, String

          # @!attribute type
          #
          #   @return [Symbol, :sandbox_path]
          required :type, const: :sandbox_path

          # @!attribute updated_at
          #   When the resource was last updated.
          #
          #   @return [Time]
          required :updated_at, Time

          # @!method initialize(id:, created_at:, description:, instructions:, is_output:, path:, updated_at:, type: :sandbox_path)
          #   A folder or file that the session's sandbox already holds.
          #
          #   @param id [String] Unique identifier of the resource.
          #
          #   @param created_at [Time] When the resource was created.
          #
          #   @param description [String, nil] What the path holds. Null if unset.
          #
          #   @param instructions [String, nil] How the agent should use the path. Null if unset.
          #
          #   @param is_output [Boolean] Whether the agent writes finished work here.
          #
          #   @param path [String] Absolute path of the folder or file.
          #
          #   @param updated_at [Time] When the resource was last updated.
          #
          #   @param type [Symbol, :sandbox_path]
        end
      end
    end
  end
end
