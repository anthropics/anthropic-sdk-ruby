# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsRetryStatusExhausted < Anthropic::Internal::Type::BaseModel
          # @!attribute type
          #
          #   @return [Symbol, :exhausted]
          required :type, const: :exhausted

          # @!method initialize(type: :exhausted)
          #   This turn is dead and the session returns to idle. Client may send a new prompt.
          #   User messages that the agent has not yet read stay queued for a later turn. If
          #   the session has `async_tools` enabled, it can stay `running` with no time limit.
          #   The client can send a new prompt before it goes idle, which can end open tool
          #   calls. It can also go idle with `requires_action` if a tool call still waits on
          #   the client.
          #
          #   @param type [Symbol, :exhausted]
        end
      end
    end
  end
end
