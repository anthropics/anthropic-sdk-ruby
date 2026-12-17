# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsAgentToolEvaluationAskOnce < Anthropic::Internal::Type::BaseModel
          # @!attribute type
          #
          #   @return [Symbol, :ask_once]
          required :type, const: :ask_once

          # @!method initialize(type: :ask_once)
          #   This version of the MCP skill has no current approval in this session. The
          #   skill's permission_policy is ask_once, so evaluated_permission is "ask".
          #
          #   @param type [Symbol, :ask_once]
        end
      end
    end
  end
end
