# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module MemoryStores
          class BetaManagedAgentsBedrockSessionActor < Anthropic::Internal::Type::BaseModel
            # @!attribute session_id
            #   ID of the session (`sesn_...`).
            #
            #   @return [String]
            required :session_id, String

            # @!attribute session_thread_id
            #   ID of the thread whose agent made the call (`sthr_...`).
            #
            #   @return [String]
            required :session_thread_id, String

            # @!attribute tool_use_id
            #   The `id` of the call's `agent.tool_use` event (`sevt_...`).
            #
            #   @return [String]
            required :tool_use_id, String

            # @!attribute type
            #
            #   @return [Symbol, :session_actor]
            required :type, const: :session_actor

            # @!method initialize(session_id:, session_thread_id:, tool_use_id:, type: :session_actor)
            #   A write that an agent made through a memory tool.
            #
            #   @param session_id [String] ID of the session (`sesn_...`).
            #
            #   @param session_thread_id [String] ID of the thread whose agent made the call (`sthr_...`).
            #
            #   @param tool_use_id [String] The `id` of the call's `agent.tool_use` event (`sevt_...`).
            #
            #   @param type [Symbol, :session_actor]
          end
        end
      end
    end
  end
end
