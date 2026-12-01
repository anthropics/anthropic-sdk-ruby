# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockMCPElicitationAccept < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationAccept,
                  Anthropic::Internal::AnyHash
                )
              end

            sig { returns(Symbol) }
            attr_accessor :type

            # Send this in any of three cases: your application has completed the consent (see
            # the parameters of `user.mcp_elicitation_response`), the person has already given
            # the same consent at a different link, or the person needs a new link. The
            # service then makes the tool call again with the same input, and writes no second
            # `agent.mcp_tool_use` event. If the tool is by then removed or disabled, or the
            # `mcp_servers` entry of that name has changed, the service does not make the
            # call, and the tool call ends with an error result. If the first call already
            # changed something, that change can happen twice. `accept` does not show that the
            # consent succeeded: only the MCP server knows that, and it can ask again with a
            # new `agent.mcp_elicitation`.
            sig { params(type: Symbol).returns(T.attached_class) }
            def self.new(type: :accept)
            end

            sig { override.returns({ type: Symbol }) }
            def to_hash
            end
          end
        end
      end
    end
  end
end
