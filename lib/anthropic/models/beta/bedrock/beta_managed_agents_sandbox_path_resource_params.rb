# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsSandboxPathResourceParams < Anthropic::Internal::Type::BaseModel
          # @!attribute path
          #   Absolute path of the folder or file. Up to 1024 printable ASCII characters, with
          #   no ".." segment and no template variable.
          #
          #   @return [String]
          required :path, String

          # @!attribute type
          #
          #   @return [Symbol, :sandbox_path]
          required :type, const: :sandbox_path

          # @!attribute description
          #   What the path holds. Given to the model as context. Up to 1024 characters.
          #
          #   @return [String, nil]
          optional :description, String, nil?: true

          # @!attribute instructions
          #   How the agent should use the path. Given to the model as context. Up to 4096
          #   characters.
          #
          #   @return [String, nil]
          optional :instructions, String, nil?: true

          # @!attribute is_output
          #   Whether the agent writes finished work here. If true, the model is told to put
          #   finished work there. Defaults to false, which null also selects.
          #
          #   @return [Boolean, nil]
          optional :is_output, Anthropic::Internal::Type::Boolean, nil?: true

          # @!method initialize(path:, description: nil, instructions: nil, is_output: nil, type: :sandbox_path)
          #   A folder or file that the session's sandbox already holds. Nothing is mounted,
          #   and the path is not checked to exist. The session's agent must have the `read`
          #   tool enabled.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathResourceParams}
          #   for more details.
          #
          #   @param path [String] Absolute path of the folder or file. Up to 1024 printable ASCII characters, with
          #
          #   @param description [String, nil] What the path holds. Given to the model as context. Up to 1024 characters.
          #
          #   @param instructions [String, nil] How the agent should use the path. Given to the model as context. Up to 4096 cha
          #
          #   @param is_output [Boolean, nil] Whether the agent writes finished work here. If true, the model is told to put f
          #
          #   @param type [Symbol, :sandbox_path]
        end
      end
    end
  end
end
