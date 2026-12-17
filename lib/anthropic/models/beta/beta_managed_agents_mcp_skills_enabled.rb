# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaManagedAgentsMCPSkillsEnabled < Anthropic::Internal::Type::BaseModel
        # @!attribute default_config
        #   Default configuration for all skills from this server.
        #
        #   @return [Anthropic::Models::Beta::BetaManagedAgentsMCPSkillsDefaultConfig]
        required :default_config, -> { Anthropic::Beta::BetaManagedAgentsMCPSkillsDefaultConfig }

        # @!attribute type
        #
        #   @return [Symbol, :enabled]
        required :type, const: :enabled

        # @!method initialize(default_config:, type: :enabled)
        #   The agent can read this server's skills.
        #
        #   @param default_config [Anthropic::Models::Beta::BetaManagedAgentsMCPSkillsDefaultConfig] Default configuration for all skills from this server.
        #
        #   @param type [Symbol, :enabled]
      end
    end

    BetaManagedAgentsMCPSkillsEnabled = Beta::BetaManagedAgentsMCPSkillsEnabled
  end
end
