# typed: strong

module Anthropic
  module Resources
    class Beta
      class Bedrock
        class BedrockAgents
          class BedrockVersions
            # List Agent Versions
            sig do
              params(
                agent_id: String,
                limit: Integer,
                page: String,
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(
                Anthropic::Internal::PageCursor[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentListItem
                ]
              )
            end
            def list(
              # Path param: Agent ID to list versions for.
              agent_id,
              # Query param: Maximum results per page. Default 20, maximum 100.
              limit: nil,
              # Query param: Opaque pagination cursor.
              page: nil,
              # Header param: This endpoint is in beta: requests must send
              # `managed-agents-2026-04-01` in this header.
              betas: nil,
              request_options: {}
            )
            end

            # @api private
            sig { params(client: Anthropic::Client).returns(T.attached_class) }
            def self.new(client:)
            end
          end
        end
      end
    end
  end
end
