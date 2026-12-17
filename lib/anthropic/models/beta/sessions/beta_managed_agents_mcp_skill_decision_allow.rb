# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsMCPSkillDecisionAllow < Anthropic::Internal::Type::BaseModel
          # @!attribute type
          #
          #   @return [Symbol, :allow]
          required :type, const: :allow

          # @!method initialize(type: :allow)
          #   The client allowed the agent to read the MCP skill.
          #
          #   @param type [Symbol, :allow]
        end
      end
    end
  end
end
