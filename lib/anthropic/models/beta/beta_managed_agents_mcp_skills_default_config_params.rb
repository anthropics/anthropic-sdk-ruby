# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaManagedAgentsMCPSkillsDefaultConfigParams < Anthropic::Internal::Type::BaseModel
        # @!attribute permission_policy
        #   Permission policy for reading a skill. Defaults to `ask_once`.
        #
        #   @return [Anthropic::Models::Beta::BetaManagedAgentsAlwaysAllowPolicy, Anthropic::Models::Beta::BetaManagedAgentsAskOncePolicy, Anthropic::Models::Beta::BetaManagedAgentsAutoPolicy, nil]
        optional :permission_policy,
                 union: -> { Anthropic::Beta::BetaManagedAgentsMCPSkillPermissionPolicy },
                 nil?: true

        # @!method initialize(permission_policy: nil)
        #   Default configuration for all skills from an MCP server.
        #
        #   @param permission_policy [Anthropic::Models::Beta::BetaManagedAgentsAlwaysAllowPolicy, Anthropic::Models::Beta::BetaManagedAgentsAskOncePolicy, Anthropic::Models::Beta::BetaManagedAgentsAutoPolicy, nil] Permission policy for reading a skill. Defaults to `ask_once`.
      end
    end

    BetaManagedAgentsMCPSkillsDefaultConfigParams = Beta::BetaManagedAgentsMCPSkillsDefaultConfigParams
  end
end
