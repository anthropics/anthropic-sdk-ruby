# typed: strong

module Anthropic
  module Models
    BetaManagedAgentsMCPSkillsEnabledParams =
      Beta::BetaManagedAgentsMCPSkillsEnabledParams

    module Beta
      class BetaManagedAgentsMCPSkillsEnabledParams < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaManagedAgentsMCPSkillsEnabledParams,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :type

        # Default configuration for all skills from this server.
        sig do
          returns(
            T.nilable(
              Anthropic::Beta::BetaManagedAgentsMCPSkillsDefaultConfigParams
            )
          )
        end
        attr_reader :default_config

        sig do
          params(
            default_config:
              T.nilable(
                Anthropic::Beta::BetaManagedAgentsMCPSkillsDefaultConfigParams::OrHash
              )
          ).void
        end
        attr_writer :default_config

        # The agent can read this server's skills.
        sig do
          params(
            default_config:
              T.nilable(
                Anthropic::Beta::BetaManagedAgentsMCPSkillsDefaultConfigParams::OrHash
              ),
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # Default configuration for all skills from this server.
          default_config: nil,
          type: :enabled
        )
        end

        sig do
          override.returns(
            {
              type: Symbol,
              default_config:
                T.nilable(
                  Anthropic::Beta::BetaManagedAgentsMCPSkillsDefaultConfigParams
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
