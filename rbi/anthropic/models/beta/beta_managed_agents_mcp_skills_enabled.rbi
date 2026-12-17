# typed: strong

module Anthropic
  module Models
    BetaManagedAgentsMCPSkillsEnabled = Beta::BetaManagedAgentsMCPSkillsEnabled

    module Beta
      class BetaManagedAgentsMCPSkillsEnabled < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaManagedAgentsMCPSkillsEnabled,
              Anthropic::Internal::AnyHash
            )
          end

        # Default configuration for all skills from this server.
        sig do
          returns(Anthropic::Beta::BetaManagedAgentsMCPSkillsDefaultConfig)
        end
        attr_reader :default_config

        sig do
          params(
            default_config:
              Anthropic::Beta::BetaManagedAgentsMCPSkillsDefaultConfig::OrHash
          ).void
        end
        attr_writer :default_config

        sig { returns(Symbol) }
        attr_accessor :type

        # The agent can read this server's skills.
        sig do
          params(
            default_config:
              Anthropic::Beta::BetaManagedAgentsMCPSkillsDefaultConfig::OrHash,
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # Default configuration for all skills from this server.
          default_config:,
          type: :enabled
        )
        end

        sig do
          override.returns(
            {
              default_config:
                Anthropic::Beta::BetaManagedAgentsMCPSkillsDefaultConfig,
              type: Symbol
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
