# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsSessionRequiresAction < Anthropic::Internal::Type::BaseModel
          # @!attribute event_ids
          #   The ids of events the agent is blocked on. Resolving fewer than all re-emits
          #   `session.status_idle` with the remainder. If the session has `async_tools`
          #   enabled, it can go to `running` first, and the next idle event can list other
          #   ids. Several idle events can list the same id, so execute each call only once.
          #
          #   @return [Array<String>]
          required :event_ids, Anthropic::Internal::Type::ArrayOf[String]

          # @!attribute type
          #
          #   @return [Symbol, :requires_action]
          required :type, const: :requires_action

          # @!method initialize(event_ids:, type: :requires_action)
          #   The agent is idle waiting on one or more blocking user-input events (tool
          #   confirmation, custom tool result, etc.). Resolving all of them transitions the
          #   session back to running. If the session has `async_tools` enabled, it can also
          #   go back to running after some of them are resolved, after an accepted
          #   `user.message`, or with no input from the client.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Sessions::BetaManagedAgentsSessionRequiresAction} for
          #   more details.
          #
          #   @param event_ids [Array<String>] The ids of events the agent is blocked on. Resolving fewer than all re-emits
          #
          #   @param type [Symbol, :requires_action]
        end
      end
    end
  end
end
