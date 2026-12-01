# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsSandboxPathSkillParams < Anthropic::Internal::Type::BaseModel
          # @!attribute path
          #   Absolute path of the folder. Up to 1024 printable ASCII characters, with no ".."
          #   segment and no template variable. Not `/mnt/memory` or anything under it,
          #   because sessions write there.
          #
          #   @return [String]
          required :path, String

          # @!attribute type
          #
          #   @return [Symbol, :sandbox_path]
          required :type, const: :sandbox_path

          # @!method initialize(path:, type: :sandbox_path)
          #   A folder in the session's sandbox that contains skills. The session's agent must
          #   have the `read` tool enabled.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathSkillParams} for
          #   more details.
          #
          #   @param path [String] Absolute path of the folder. Up to 1024 printable ASCII characters, with no ".."
          #
          #   @param type [Symbol, :sandbox_path]
        end
      end
    end
  end
end
