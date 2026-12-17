# typed: strong

module Anthropic
  module Models
    BetaManagedAgentsAskOncePolicy = Beta::BetaManagedAgentsAskOncePolicy

    module Beta
      class BetaManagedAgentsAskOncePolicy < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaManagedAgentsAskOncePolicy,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :type

        # The agent asks for confirmation once for each version of a skill in a session.
        sig { params(type: Symbol).returns(T.attached_class) }
        def self.new(type: :ask_once)
        end

        sig { override.returns({ type: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
