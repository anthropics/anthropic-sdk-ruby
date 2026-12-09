# typed: strong

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsRetryStatusExhausted < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusExhausted,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :type

          # This turn is dead and the session returns to idle. Client may send a new prompt.
          # User messages that the agent has not yet read stay queued for a later turn. If
          # the session has `async_tools` enabled, it can stay `running` with no time limit.
          # The client can send a new prompt before it goes idle, which can end open tool
          # calls. It can also go idle with `requires_action` if a tool call still waits on
          # the client.
          sig { params(type: Symbol).returns(T.attached_class) }
          def self.new(type: :exhausted)
          end

          sig { override.returns({ type: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
