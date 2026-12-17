# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaManagedAgentsMCPSkillsEnabledParams < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, :enabled]
        required :type, const: :enabled

        # @!attribute default_config
        #   Default configuration for all skills from this server.
        #
        #   @return [Anthropic::Models::Beta::BetaManagedAgentsMCPSkillsDefaultConfigParams, nil]
        optional :default_config,
                 -> { Anthropic::Beta::BetaManagedAgentsMCPSkillsDefaultConfigParams },
                 nil?: true

        # @!method initialize(default_config: nil, type: :enabled)
        #   The agent can read this server's skills.
        #
        #   @param default_config [Anthropic::Models::Beta::BetaManagedAgentsMCPSkillsDefaultConfigParams, nil] Default configuration for all skills from this server.
        #
        #   @param type [Symbol, :enabled]
      end
    end

    BetaManagedAgentsMCPSkillsEnabledParams = Beta::BetaManagedAgentsMCPSkillsEnabledParams
  end
end
