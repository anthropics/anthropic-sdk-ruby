# typed: strong

module Anthropic
  module Models
    BetaManagedAgentsMCPSkillsDefaultConfigParams =
      Beta::BetaManagedAgentsMCPSkillsDefaultConfigParams

    module Beta
      class BetaManagedAgentsMCPSkillsDefaultConfigParams < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaManagedAgentsMCPSkillsDefaultConfigParams,
              Anthropic::Internal::AnyHash
            )
          end

        # Permission policy for reading a skill. Defaults to `ask_once`.
        sig do
          returns(
            T.nilable(
              T.any(
                Anthropic::Beta::BetaManagedAgentsAlwaysAllowPolicy,
                Anthropic::Beta::BetaManagedAgentsAskOncePolicy,
                Anthropic::Beta::BetaManagedAgentsAutoPolicy
              )
            )
          )
        end
        attr_accessor :permission_policy

        # Default configuration for all skills from an MCP server.
        sig do
          params(
            permission_policy:
              T.nilable(
                T.any(
                  Anthropic::Beta::BetaManagedAgentsAlwaysAllowPolicy::OrHash,
                  Anthropic::Beta::BetaManagedAgentsAskOncePolicy::OrHash,
                  Anthropic::Beta::BetaManagedAgentsAutoPolicy::OrHash
                )
              )
          ).returns(T.attached_class)
        end
        def self.new(
          # Permission policy for reading a skill. Defaults to `ask_once`.
          permission_policy: nil
        )
        end

        sig do
          override.returns(
            {
              permission_policy:
                T.nilable(
                  T.any(
                    Anthropic::Beta::BetaManagedAgentsAlwaysAllowPolicy,
                    Anthropic::Beta::BetaManagedAgentsAskOncePolicy,
                    Anthropic::Beta::BetaManagedAgentsAutoPolicy
                  )
                )
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
