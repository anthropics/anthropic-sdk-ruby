# typed: strong

module Anthropic
  module Models
    module Beta
      module Sessions
        # Allows or denies the agent's request to read an MCP skill when that request
        # needs confirmation.
        module BetaManagedAgentsMCPSkillDecisionParams
          extend Anthropic::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionAllowParams,
                Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionDenyParams
              )
            end

          module Type
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionParams::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ALLOW =
              T.let(
                :allow,
                Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionParams::Type::TaggedSymbol
              )
            DENY =
              T.let(
                :deny,
                Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionParams::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionParams::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionParams::Variants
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
                Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionParams::Type::OrSymbol,
              message: T.nilable(String)
            ).returns(
              Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionParams::Variants
            )
          end
          def self.new(
            type:,
            # Optional text that tells the agent why the read was denied. Maximum 10,000
            # characters.
            message: nil
          )
          end
        end
      end
    end
  end
end
