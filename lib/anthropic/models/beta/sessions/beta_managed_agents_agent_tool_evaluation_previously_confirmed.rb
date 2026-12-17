# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsAgentToolEvaluationPreviouslyConfirmed < Anthropic::Internal::Type::BaseModel
          # @!attribute confirmation_id
          #   The id of the `user.mcp_skill_confirmation` event that gave the approval.
          #
          #   @return [String]
          required :confirmation_id, String

          # @!attribute type
          #
          #   @return [Symbol, :previously_confirmed]
          required :type, const: :previously_confirmed

          # @!method initialize(confirmation_id:, type: :previously_confirmed)
          #   The client already approved this version of the MCP skill in this session. The
          #   agent can read the skill, and evaluated_permission is "allow".
          #
          #   @param confirmation_id [String] The id of the `user.mcp_skill_confirmation` event that gave the approval.
          #
          #   @param type [Symbol, :previously_confirmed]
        end
      end
    end
  end
end
