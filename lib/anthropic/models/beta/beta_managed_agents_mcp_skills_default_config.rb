# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaManagedAgentsMCPSkillsDefaultConfig < Anthropic::Internal::Type::BaseModel
        # @!attribute permission_policy
        #   Permission policy for reading a skill.
        #
        #   @return [Anthropic::Models::Beta::BetaManagedAgentsAlwaysAllowPolicy, Anthropic::Models::Beta::BetaManagedAgentsAskOncePolicy, Anthropic::Models::Beta::BetaManagedAgentsAutoPolicy]
        required :permission_policy, union: -> { Anthropic::Beta::BetaManagedAgentsMCPSkillPermissionPolicy }

        # @!method initialize(permission_policy:)
        #   Resolved default configuration for all skills from an MCP server.
        #
        #   @param permission_policy [Anthropic::Models::Beta::BetaManagedAgentsAlwaysAllowPolicy, Anthropic::Models::Beta::BetaManagedAgentsAskOncePolicy, Anthropic::Models::Beta::BetaManagedAgentsAutoPolicy] Permission policy for reading a skill.
      end
    end

    BetaManagedAgentsMCPSkillsDefaultConfig = Beta::BetaManagedAgentsMCPSkillsDefaultConfig
  end
end
