# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsMCPSkillDecisionDeny < Anthropic::Internal::Type::BaseModel
          # @!attribute message
          #   Why the read was denied. Null if no message was sent.
          #
          #   @return [String, nil]
          required :message, String, nil?: true

          # @!attribute type
          #
          #   @return [Symbol, :deny]
          required :type, const: :deny

          # @!method initialize(message:, type: :deny)
          #   The client denied the agent's request to read the MCP skill.
          #
          #   @param message [String, nil] Why the read was denied. Null if no message was sent.
          #
          #   @param type [Symbol, :deny]
        end
      end
    end
  end
end
