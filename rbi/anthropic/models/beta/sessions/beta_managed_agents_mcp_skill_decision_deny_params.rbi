# typed: strong

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsMCPSkillDecisionDenyParams < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Sessions::BetaManagedAgentsMCPSkillDecisionDenyParams,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :type

          # Optional text that tells the agent why the read was denied. Maximum 10,000
          # characters.
          sig { returns(T.nilable(String)) }
          attr_accessor :message

          # Denies the read. The agent receives an error result instead.
          sig do
            params(message: T.nilable(String), type: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # Optional text that tells the agent why the read was denied. Maximum 10,000
            # characters.
            message: nil,
            type: :deny
          )
          end

          sig { override.returns({ type: Symbol, message: T.nilable(String) }) }
          def to_hash
          end
        end
      end
    end
  end
end
