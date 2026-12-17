# typed: strong

module Anthropic
  module Models
    BetaManagedAgentsMCPSkillsDefaultConfig =
      Beta::BetaManagedAgentsMCPSkillsDefaultConfig

    module Beta
      class BetaManagedAgentsMCPSkillsDefaultConfig < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaManagedAgentsMCPSkillsDefaultConfig,
              Anthropic::Internal::AnyHash
            )
          end

        # Permission policy for reading a skill.
        sig do
          returns(
            Anthropic::Beta::BetaManagedAgentsMCPSkillPermissionPolicy::Variants
          )
        end
        attr_accessor :permission_policy

        # Resolved default configuration for all skills from an MCP server.
        sig do
          params(
            permission_policy:
              T.any(
                Anthropic::Beta::BetaManagedAgentsAlwaysAllowPolicy::OrHash,
                Anthropic::Beta::BetaManagedAgentsAskOncePolicy::OrHash,
                Anthropic::Beta::BetaManagedAgentsAutoPolicy::OrHash
              )
          ).returns(T.attached_class)
        end
        def self.new(
          # Permission policy for reading a skill.
          permission_policy:
        )
        end

        sig do
          override.returns(
            {
              permission_policy:
                Anthropic::Beta::BetaManagedAgentsMCPSkillPermissionPolicy::Variants
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
