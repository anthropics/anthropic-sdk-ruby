# typed: strong

module Anthropic
  module Models
    BetaManagedAgentsSessionAsyncToolsDisabled =
      Beta::BetaManagedAgentsSessionAsyncToolsDisabled

    module Beta
      class BetaManagedAgentsSessionAsyncToolsDisabled < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsDisabled,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :type

        # The agent waits for the results of its tool calls before resuming work.
        sig { params(type: Symbol).returns(T.attached_class) }
        def self.new(type: :disabled)
        end

        sig { override.returns({ type: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
