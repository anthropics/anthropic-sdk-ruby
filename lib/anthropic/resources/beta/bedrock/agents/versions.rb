# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Bedrock
        class BedrockAgents
          class BedrockVersions
            # List Agent Versions
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Bedrock::Agents::BedrockVersionListParams} for more
            # details.
            #
            # @overload list(agent_id, limit: nil, page: nil, betas: nil, request_options: {})
            #
            # @param agent_id [String] Path param: Agent ID to list versions for.
            #
            # @param limit [Integer] Query param: Maximum results per page. Default 20, maximum 100.
            #
            # @param page [String] Query param: Opaque pagination cursor.
            #
            # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send…
            #
            # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockAgentListItem>]
            #
            # @see Anthropic::Models::Beta::Bedrock::Agents::BedrockVersionListParams
            def list(agent_id, params = {})
              query_params = [:limit, :page]
              parsed, options =
                Anthropic::Beta::Bedrock::Agents::BedrockVersionListParams.dump_request(params, :agent_id)
              query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
              @client.request(
                qualifiers: {beta: "true", bedrock: "true"},
                span_name: Anthropic::Internal::Tracing::SpanName::AGENTS_VERSIONS_LIST,
                span_attributes: {"gen_ai.agent.id" => agent_id},
                span_route: "/v1/agents/{agent_id}/versions",
                span_query: %w[limit page],
                method: :get,
                path: ["v1/agents/%1$s/versions", agent_id],
                query: query,
                headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
                page: Anthropic::Internal::PageCursor,
                model: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockAgentListItem,
                options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
              )
            end

            # @api private
            #
            # @param client [Anthropic::Client]
            def initialize(client:)
              @client = client
            end
          end
        end
      end
    end
  end
end
