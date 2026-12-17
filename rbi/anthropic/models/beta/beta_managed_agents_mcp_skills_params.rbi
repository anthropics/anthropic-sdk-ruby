# typed: strong

module Anthropic
  module Models
    BetaManagedAgentsMCPSkillsParams = Beta::BetaManagedAgentsMCPSkillsParams

    module Beta
      # Whether the agent can read an MCP server's skills.
      module BetaManagedAgentsMCPSkillsParams
        extend Anthropic::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaManagedAgentsMCPSkillsEnabledParams,
              Anthropic::Beta::BetaManagedAgentsMCPSkillsDisabledParams
            )
          end

        module Type
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Anthropic::Beta::BetaManagedAgentsMCPSkillsParams::Type
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ENABLED =
            T.let(
              :enabled,
              Anthropic::Beta::BetaManagedAgentsMCPSkillsParams::Type::TaggedSymbol
            )
          DISABLED =
            T.let(
              :disabled,
              Anthropic::Beta::BetaManagedAgentsMCPSkillsParams::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::BetaManagedAgentsMCPSkillsParams::Type::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        sig do
          override.returns(
            T::Array[
              Anthropic::Beta::BetaManagedAgentsMCPSkillsParams::Variants
            ]
          )
        end
        def self.variants
        end

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        sig do
          params(
            type:
              Anthropic::Beta::BetaManagedAgentsMCPSkillsParams::Type::OrSymbol,
            default_config:
              T.nilable(
                Anthropic::Beta::BetaManagedAgentsMCPSkillsDefaultConfigParams::OrHash
              )
          ).returns(Anthropic::Beta::BetaManagedAgentsMCPSkillsParams::Variants)
        end
        def self.new(
          type:,
          # Default configuration for all skills from this server.
          default_config: nil
        )
        end
      end
    end
  end
end
