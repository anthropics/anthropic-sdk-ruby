# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsSandboxPathSkill < Anthropic::Internal::Type::BaseModel
          # @!attribute path
          #   Absolute path of the folder.
          #
          #   @return [String]
          required :path, String

          # @!attribute type
          #
          #   @return [Symbol, :sandbox_path]
          required :type, const: :sandbox_path

          # @!method initialize(path:, type: :sandbox_path)
          #   A folder in the session's sandbox that contains skills, as returned in API
          #   responses.
          #
          #   @param path [String] Absolute path of the folder.
          #
          #   @param type [Symbol, :sandbox_path]
        end
      end
    end
  end
end
