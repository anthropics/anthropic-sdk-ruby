# typed: strong

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsMCPSkillDecisionDeny < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionDeny,
                Anthropic::Internal::AnyHash
              )
            end

          # Why the read was denied. Null if no message was sent.
          sig { returns(T.nilable(String)) }
          attr_accessor :message

          sig { returns(Symbol) }
          attr_accessor :type

          # The client denied the agent's request to read the MCP skill.
          sig do
            params(message: T.nilable(String), type: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # Why the read was denied. Null if no message was sent.
            message:,
            type: :deny
          )
          end

          sig { override.returns({ message: T.nilable(String), type: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
