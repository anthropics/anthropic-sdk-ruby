# typed: strong

module Anthropic
  module Models
    BetaManagedAgentsMCPSkillPermissionPolicy =
      Beta::BetaManagedAgentsMCPSkillPermissionPolicy

    module Beta
      # Permission policy for reading a skill from an MCP server.
      module BetaManagedAgentsMCPSkillPermissionPolicy
        extend Anthropic::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaManagedAgentsAlwaysAllowPolicy,
              Anthropic::Beta::BetaManagedAgentsAskOncePolicy,
              Anthropic::Beta::BetaManagedAgentsAutoPolicy
            )
          end

        module Type
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Anthropic::Beta::BetaManagedAgentsMCPSkillPermissionPolicy::Type
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ALWAYS_ALLOW =
            T.let(
              :always_allow,
              Anthropic::Beta::BetaManagedAgentsMCPSkillPermissionPolicy::Type::TaggedSymbol
            )
          ASK_ONCE =
            T.let(
              :ask_once,
              Anthropic::Beta::BetaManagedAgentsMCPSkillPermissionPolicy::Type::TaggedSymbol
            )
          AUTO =
            T.let(
              :auto,
              Anthropic::Beta::BetaManagedAgentsMCPSkillPermissionPolicy::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::BetaManagedAgentsMCPSkillPermissionPolicy::Type::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        sig do
          override.returns(
            T::Array[
              Anthropic::Beta::BetaManagedAgentsMCPSkillPermissionPolicy::Variants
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
              Anthropic::Beta::BetaManagedAgentsMCPSkillPermissionPolicy::Type::OrSymbol
          ).returns(
            Anthropic::Beta::BetaManagedAgentsMCPSkillPermissionPolicy::Variants
          )
        end
        def self.new(type:)
        end
      end
    end
  end
end
