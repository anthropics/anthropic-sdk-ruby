# typed: strong

module Anthropic
  module Models
    BetaManagedAgentsSessionAsyncToolsEnabledParams =
      Beta::BetaManagedAgentsSessionAsyncToolsEnabledParams

    module Beta
      class BetaManagedAgentsSessionAsyncToolsEnabledParams < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsEnabledParams,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :type

        # The agent can keep working while its tool calls run.
        sig { params(type: Symbol).returns(T.attached_class) }
        def self.new(type: :enabled)
        end

        sig { override.returns({ type: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
