# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module MemoryStores
          class BetaManagedAgentsBedrockSessionActor < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockSessionActor,
                  Anthropic::Internal::AnyHash
                )
              end

            # ID of the session (`sesn_...`).
            sig { returns(String) }
            attr_accessor :session_id

            # ID of the thread whose agent made the call (`sthr_...`).
            sig { returns(String) }
            attr_accessor :session_thread_id

            # The `id` of the call's `agent.tool_use` event (`sevt_...`).
            sig { returns(String) }
            attr_accessor :tool_use_id

            sig { returns(Symbol) }
            attr_accessor :type

            # A write that an agent made through a memory tool.
            sig do
              params(
                session_id: String,
                session_thread_id: String,
                tool_use_id: String,
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # ID of the session (`sesn_...`).
              session_id:,
              # ID of the thread whose agent made the call (`sthr_...`).
              session_thread_id:,
              # The `id` of the call's `agent.tool_use` event (`sevt_...`).
              tool_use_id:,
              type: :session_actor
            )
            end

            sig do
              override.returns(
                {
                  session_id: String,
                  session_thread_id: String,
                  tool_use_id: String,
                  type: Symbol
                }
              )
            end
            def to_hash
            end
          end
        end
      end
    end
  end
end
