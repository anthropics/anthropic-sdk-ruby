# typed: strong

module Anthropic
  module Models
    BetaManagedAgentsMCPServerURLDefinition =
      Beta::BetaManagedAgentsMCPServerURLDefinition

    module Beta
      class BetaManagedAgentsMCPServerURLDefinition < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaManagedAgentsMCPServerURLDefinition,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :name

        # Whether the agent can read this server's skills.
        sig do
          returns(
            T.nilable(Anthropic::Beta::BetaManagedAgentsMCPSkills::Variants)
          )
        end
        attr_accessor :skills

        sig { returns(Symbol) }
        attr_accessor :type

        sig { returns(String) }
        attr_accessor :url

        # URL-based MCP server connection as returned in API responses.
        sig do
          params(
            name: String,
            skills:
              T.nilable(
                T.any(
                  Anthropic::Beta::BetaManagedAgentsMCPSkillsEnabled::OrHash,
                  Anthropic::Beta::BetaManagedAgentsMCPSkillsDisabled::OrHash
                )
              ),
            url: String,
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          name:,
          # Whether the agent can read this server's skills.
          skills:,
          url:,
          type: :url
        )
        end

        sig do
          override.returns(
            {
              name: String,
              skills:
                T.nilable(
                  Anthropic::Beta::BetaManagedAgentsMCPSkills::Variants
                ),
              type: Symbol,
              url: String
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
