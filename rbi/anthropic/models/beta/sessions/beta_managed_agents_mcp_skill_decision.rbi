# typed: strong

module Anthropic
  module Models
    module Beta
      module Sessions
        # The client's decision to allow or deny the agent's request to read an MCP skill.
        module BetaManagedAgentsMCPSkillDecision
          extend Anthropic::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionAllow,
                Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionDeny
              )
            end

          module Type
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecision::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ALLOW =
              T.let(
                :allow,
                Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecision::Type::TaggedSymbol
              )
            DENY =
              T.let(
                :deny,
                Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecision::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecision::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecision::Variants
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
                Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecision::Type::OrSymbol,
              message: T.nilable(String)
            ).returns(
              Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecision::Variants
            )
          end
          def self.new(
            type:,
            # Why the read was denied. Null if no message was sent.
            message: nil
          )
          end
        end
      end
    end
  end
end
