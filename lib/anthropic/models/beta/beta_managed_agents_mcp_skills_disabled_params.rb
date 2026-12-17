# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaManagedAgentsMCPSkillsDisabledParams < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, :disabled]
        required :type, const: :disabled

        # @!method initialize(type: :disabled)
        #   The agent cannot read this server's skills.
        #
        #   @param type [Symbol, :disabled]
      end
    end

    BetaManagedAgentsMCPSkillsDisabledParams = Beta::BetaManagedAgentsMCPSkillsDisabledParams
  end
end
