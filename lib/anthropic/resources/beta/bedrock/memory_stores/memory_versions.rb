# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Bedrock
        class BedrockMemoryStores
          class BedrockMemoryVersions
            # Retrieve a Memory Version
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Bedrock::MemoryStores::BedrockMemoryVersionRetrieveParams}
            # for more details.
            #
            # @overload retrieve(memory_version_id, memory_store_id:, view: nil, betas: nil, request_options: {})
            #
            # @param memory_version_id [String] Path param: The ID of the memory version to retrieve (`memver_...`).
            #
            # @param memory_store_id [String] Path param: The ID of the memory store that holds the version (`memstore_...`).
            #
            # @param view [Symbol, Anthropic::Models::Beta::MemoryStores::BetaManagedAgentsMemoryView] Query param: Whether a `memory` or `memory_version` in the response includes its
            #
            # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
            #
            # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [Anthropic::Models::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryVersion]
            #
            # @see Anthropic::Models::Beta::Bedrock::MemoryStores::BedrockMemoryVersionRetrieveParams
            def retrieve(memory_version_id, params)
              query_params = [:view]
              parsed, options =
                Anthropic::Beta::Bedrock::MemoryStores::BedrockMemoryVersionRetrieveParams.dump_request(
                  params,
                  :memory_version_id
                )
              memory_store_id =
                parsed.delete(:memory_store_id) do
                  raise ArgumentError.new("missing required path argument #{_1}")
                end
              query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
              @client.request(
                qualifiers: {beta: "true", bedrock: "true"},
                span_name: Anthropic::Internal::Tracing::SpanName::MEMORY_STORES_MEMORY_VERSIONS_RETRIEVE,
                span_attributes: {
                  "gen_ai.memory.store.id" => memory_store_id,
                  "anthropic.memory_store.memory_version.id" => memory_version_id
                },
                span_route: "/v1/memory_stores/{memory_store_id}/memory_versions/{memory_version_id}",
                span_query: %w[view],
                method: :get,
                path: ["v1/memory_stores/%1$s/memory_versions/%2$s", memory_store_id, memory_version_id],
                query: query,
                headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
                model: Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryVersion,
                options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
              )
            end

            # List Memory Versions
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Bedrock::MemoryStores::BedrockMemoryVersionListParams}
            # for more details.
            #
            # @overload list(memory_store_id, created_at_gte: nil, created_at_lte: nil, created_by_me: nil, limit: nil, memory_id: nil, operation: nil, page: nil, session_id: nil, session_thread_id: nil, tool_use_id: nil, view: nil, betas: nil, request_options: {})
            #
            # @param memory_store_id [String] Path param: The ID of the memory store whose version history to list (
            #
            # @param created_at_gte [Time] Query param: Return versions created at or after this time (inclusive).
            #
            # @param created_at_lte [Time] Query param: Return versions created at or before this time (inclusive).
            #
            # @param created_by_me [Boolean] Query param: When true, returns only versions that the caller wrote through the
            #
            # @param limit [Integer] Query param: The maximum number of versions to return per page, from 1 to 100. D
            #
            # @param memory_id [String] Query param: Return only versions of the memory with this ID (`mem_...`). The fi
            #
            # @param operation [Symbol, Anthropic::Models::Beta::MemoryStores::BetaManagedAgentsMemoryVersionOperation] Query param: Return only versions that record this kind of change.
            #
            # @param page [String] Query param: Opaque pagination cursor from a previous response.
            #
            # @param session_id [String] Query param: Return only versions that an agent of the session with this ID wrot
            #
            # @param session_thread_id [String] Query param: Return only versions that the agent of the thread with this ID wrot
            #
            # @param tool_use_id [String] Query param: Return only the version that the tool call with this
            #
            # @param view [Symbol, Anthropic::Models::Beta::MemoryStores::BetaManagedAgentsMemoryView] Query param: Whether a `memory` or `memory_version` in the response includes its
            #
            # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
            #
            # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryVersion>]
            #
            # @see Anthropic::Models::Beta::Bedrock::MemoryStores::BedrockMemoryVersionListParams
            def list(memory_store_id, params = {})
              query_params =
                [
                  :created_at_gte,
                  :created_at_lte,
                  :created_by_me,
                  :limit,
                  :memory_id,
                  :operation,
                  :page,
                  :session_id,
                  :session_thread_id,
                  :tool_use_id,
                  :view
                ]
              parsed, options =
                Anthropic::Beta::Bedrock::MemoryStores::BedrockMemoryVersionListParams.dump_request(
                  params,
                  :memory_store_id
                )
              query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
              @client.request(
                qualifiers: {beta: "true", bedrock: "true"},
                span_name: Anthropic::Internal::Tracing::SpanName::MEMORY_STORES_MEMORY_VERSIONS_LIST,
                span_attributes: {"gen_ai.memory.store.id" => memory_store_id},
                span_route: "/v1/memory_stores/{memory_store_id}/memory_versions",
                span_query: %w[
                  created_at[gte]
                  created_at[lte]
                  created_by_me
                  limit
                  memory_id
                  operation
                  page
                  session_id
                  session_thread_id
                  tool_use_id
                  view
                ],
                method: :get,
                path: ["v1/memory_stores/%1$s/memory_versions", memory_store_id],
                query: query.transform_keys(
                  created_at_gte: "created_at[gte]",
                  created_at_lte: "created_at[lte]"
                ),
                headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
                page: Anthropic::Internal::PageCursor,
                model: Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryVersion,
                options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
              )
            end

            # Redact a Memory Version
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Bedrock::MemoryStores::BedrockMemoryVersionRedactParams}
            # for more details.
            #
            # @overload redact(memory_version_id, memory_store_id:, betas: nil, request_options: {})
            #
            # @param memory_version_id [String] Path param: The ID of the memory version to redact (`memver_...`).
            #
            # @param memory_store_id [String] Path param: The ID of the memory store that holds the version (`memstore_...`).
            #
            # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
            #
            # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [Anthropic::Models::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryVersion]
            #
            # @see Anthropic::Models::Beta::Bedrock::MemoryStores::BedrockMemoryVersionRedactParams
            def redact(memory_version_id, params)
              parsed, options =
                Anthropic::Beta::Bedrock::MemoryStores::BedrockMemoryVersionRedactParams.dump_request(
                  params,
                  :memory_version_id
                )
              memory_store_id =
                parsed.delete(:memory_store_id) do
                  raise ArgumentError.new("missing required path argument #{_1}")
                end
              @client.request(
                qualifiers: {beta: "true", bedrock: "true"},
                span_name: Anthropic::Internal::Tracing::SpanName::MEMORY_STORES_MEMORY_VERSIONS_REDACT,
                span_attributes: {
                  "gen_ai.memory.store.id" => memory_store_id,
                  "anthropic.memory_store.memory_version.id" => memory_version_id
                },
                span_route: "/v1/memory_stores/{memory_store_id}/memory_versions/{memory_version_id}/redact",
                method: :post,
                path: [
                  "v1/memory_stores/%1$s/memory_versions/%2$s/redact",
                  memory_store_id,
                  memory_version_id
                ],
                headers: parsed.transform_keys(betas: "anthropic-beta"),
                model: Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryVersion,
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
