# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockAgentMCPElicitationEvent < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockAgentMCPElicitationEvent,
                  Anthropic::Internal::AnyHash
                )
              end

            # Identifier for this event. A child thread's event has two copies, one in each
            # stream, with the same id. A `user.mcp_elicitation_response` names it in
            # `mcp_elicitation_id`.
            sig { returns(String) }
            attr_accessor :id

            # Name of the MCP server that asks. It is the same name as on the
            # `agent.mcp_tool_use` event of the waiting call, and it names an entry of
            # `mcp_servers` on the agent whose thread made the call.
            sig { returns(String) }
            attr_accessor :mcp_server_name

            # The id of the `agent.mcp_tool_use` event of the waiting call. That event has the
            # tool's name. If a child thread made the call, that event may be in the child
            # thread's stream and not in the primary thread's stream. On the primary thread's
            # copy of this event, `session_thread_id` names that thread.
            sig { returns(String) }
            attr_accessor :mcp_tool_use_id

            # Timestamp when this event was processed.
            sig { returns(Time) }
            attr_accessor :processed_at

            # What the MCP server asks the person to do.
            sig do
              returns(
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationURLRequest
              )
            end
            attr_reader :request

            sig do
              params(
                request:
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationURLRequest::OrHash
              ).void
            end
            attr_writer :request

            # The id of the child thread that made the call. It has a value only on the copy
            # of this event in the primary thread's stream. Null on the child thread's own
            # stream, and when the primary thread made the call. Both copies have the same
            # `id`, so answer once.
            sig { returns(T.nilable(String)) }
            attr_accessor :session_thread_id

            sig { returns(Symbol) }
            attr_accessor :type

            # An MCP server needs a person to act before it can finish a tool call, for
            # example to sign in or give consent at a link. MCP calls this an elicitation. The
            # person is the one who signed in through an identity provider and created the
            # session: the `person_actor` in the session's `created_by`. The service sends
            # this event only on a session that a person created and whose agent names a
            # gateway that takes the person's token. On any other session, for example one
            # whose `created_by` is a `role_actor`, a tool call whose MCP server asks ends
            # with an error result.
            #
            # Show the request to the person, then send a `user.mcp_elicitation_response`
            # event. Until then, or until a `user.interrupt` reaches the thread, the call
            # waits. Such an interrupt ends the tool call with an error result, and the
            # service applies no answer after it. The wait has no default answer and no time
            # limit, but you can answer only while the session accepts events: a terminated or
            # archived session accepts none. If the person needs a new link, send `accept`. A
            # new link comes only if the MCP server asks again.
            #
            # Act on this event when it arrives. Do not wait for `session.status_idle`, which
            # comes only when every thread is idle. The `session.thread_status_idle` event of
            # the waiting thread has `stop_reason.type` `requires_action`, and its
            # `stop_reason.event_ids` holds this event's id.
            sig do
              params(
                id: String,
                mcp_server_name: String,
                mcp_tool_use_id: String,
                processed_at: Time,
                request:
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationURLRequest::OrHash,
                session_thread_id: T.nilable(String),
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Identifier for this event. A child thread's event has two copies, one in each
              # stream, with the same id. A `user.mcp_elicitation_response` names it in
              # `mcp_elicitation_id`.
              id:,
              # Name of the MCP server that asks. It is the same name as on the
              # `agent.mcp_tool_use` event of the waiting call, and it names an entry of
              # `mcp_servers` on the agent whose thread made the call.
              mcp_server_name:,
              # The id of the `agent.mcp_tool_use` event of the waiting call. That event has the
              # tool's name. If a child thread made the call, that event may be in the child
              # thread's stream and not in the primary thread's stream. On the primary thread's
              # copy of this event, `session_thread_id` names that thread.
              mcp_tool_use_id:,
              # Timestamp when this event was processed.
              processed_at:,
              # What the MCP server asks the person to do.
              request:,
              # The id of the child thread that made the call. It has a value only on the copy
              # of this event in the primary thread's stream. Null on the child thread's own
              # stream, and when the primary thread made the call. Both copies have the same
              # `id`, so answer once.
              session_thread_id:,
              type: :"agent.mcp_elicitation"
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  mcp_server_name: String,
                  mcp_tool_use_id: String,
                  processed_at: Time,
                  request:
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationURLRequest,
                  session_thread_id: T.nilable(String),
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
