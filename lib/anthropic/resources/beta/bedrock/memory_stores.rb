# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Bedrock
        class BedrockMemoryStores
          # @return [Anthropic::Resources::Beta::Bedrock::BedrockMemoryStores::BedrockMemories]
          attr_reader :memories

          # @return [Anthropic::Resources::Beta::Bedrock::BedrockMemoryStores::BedrockMemoryVersions]
          attr_reader :memory_versions

          # Create a Memory Store
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Bedrock::BedrockMemoryStoreCreateParams} for more
          # details.
          #
          # @overload create(name:, backend: nil, description: nil, metadata: nil, betas: nil, request_options: {})
          #
          # @param name [String] Body param: The name of the memory store, 1 to 255 characters long, without cont
          #
          # @param backend [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsManagedMemoryStoreBackend, nil] Body param: Where the store's memories are kept. Omitted and null mean
          #
          # @param description [String] Body param: Free-text description of what the store contains, up to 1,024 charac
          #
          # @param metadata [Hash{Symbol=>String}] Body param: Key-value pairs for your own use. At most 16 pairs, keys up to 64 ch
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStore]
          #
          # @see Anthropic::Models::Beta::Bedrock::BedrockMemoryStoreCreateParams
          def create(params)
            parsed, options = Anthropic::Beta::Bedrock::BedrockMemoryStoreCreateParams.dump_request(params)
            header_params = {betas: "anthropic-beta"}
            @client.request(
              qualifiers: {beta: "true", bedrock: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::MEMORY_STORES_CREATE,
              span_created_id: "gen_ai.memory.store.id",
              span_route: "/v1/memory_stores",
              method: :post,
              path: "v1/memory_stores",
              headers: parsed.slice(*header_params.keys).transform_keys(header_params),
              body: parsed.except(*header_params.keys),
              model: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStore,
              options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
            )
          end

          # Retrieve a Memory Store
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Bedrock::BedrockMemoryStoreRetrieveParams} for more
          # details.
          #
          # @overload retrieve(memory_store_id, betas: nil, request_options: {})
          #
          # @param memory_store_id [String] The ID of the memory store to retrieve (`memstore_...`).
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStore]
          #
          # @see Anthropic::Models::Beta::Bedrock::BedrockMemoryStoreRetrieveParams
          def retrieve(memory_store_id, params = {})
            parsed, options =
              Anthropic::Beta::Bedrock::BedrockMemoryStoreRetrieveParams.dump_request(
                params,
                :memory_store_id
              )
            @client.request(
              qualifiers: {beta: "true", bedrock: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::MEMORY_STORES_RETRIEVE,
              span_attributes: {"gen_ai.memory.store.id" => memory_store_id},
              span_route: "/v1/memory_stores/{memory_store_id}",
              method: :get,
              path: ["v1/memory_stores/%1$s", memory_store_id],
              headers: parsed.transform_keys(betas: "anthropic-beta"),
              model: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStore,
              options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
            )
          end

          # Update a Memory Store
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Bedrock::BedrockMemoryStoreUpdateParams} for more
          # details.
          #
          # @overload update(memory_store_id, description: nil, metadata: nil, name: nil, betas: nil, request_options: {})
          #
          # @param memory_store_id [String] Path param: The ID of the memory store to update (`memstore_...`). The request f
          #
          # @param description [String, nil] Body param: New description for the store, up to 1,024 characters. Pass an empty
          #
          # @param metadata [Hash{Symbol=>String, nil}, nil] Body param: Changes to apply to the memory store's metadata. Keys you leave out
          #
          # @param name [String, nil] Body param: The new name of the memory store, 1 to 255 characters long, without
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStore]
          #
          # @see Anthropic::Models::Beta::Bedrock::BedrockMemoryStoreUpdateParams
          def update(memory_store_id, params = {})
            parsed, options =
              Anthropic::Beta::Bedrock::BedrockMemoryStoreUpdateParams.dump_request(params, :memory_store_id)
            header_params = {betas: "anthropic-beta"}
            @client.request(
              qualifiers: {beta: "true", bedrock: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::MEMORY_STORES_UPDATE,
              span_attributes: {"gen_ai.memory.store.id" => memory_store_id},
              span_route: "/v1/memory_stores/{memory_store_id}",
              method: :post,
              path: ["v1/memory_stores/%1$s", memory_store_id],
              headers: parsed.slice(*header_params.keys).transform_keys(header_params),
              body: parsed.except(*header_params.keys),
              model: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStore,
              options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
            )
          end

          # List Memory Stores
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Bedrock::BedrockMemoryStoreListParams} for more
          # details.
          #
          # @overload list(created_at_gte: nil, created_at_lte: nil, created_by_me: nil, include_archived: nil, limit: nil, page: nil, betas: nil, request_options: {})
          #
          # @param created_at_gte [Time] Query param: Return only memory stores created at or after this time (inclusive)
          #
          # @param created_at_lte [Time] Query param: Return only memory stores created at or before this time.
          #
          # @param created_by_me [Boolean] Query param: When true, returns only memory stores that the caller created. Defa
          #
          # @param include_archived [Boolean] Query param: Include archived stores in results. Defaults to false.
          #
          # @param limit [Integer] Query param: Maximum number of stores to return per page. Default 20, maximum 10
          #
          # @param page [String] Query param: Opaque pagination cursor from a previous response. It doesn't carry
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreListItem>]
          #
          # @see Anthropic::Models::Beta::Bedrock::BedrockMemoryStoreListParams
          def list(params = {})
            query_params = [
              :created_at_gte,
              :created_at_lte,
              :created_by_me,
              :include_archived,
              :limit,
              :page
            ]
            parsed, options = Anthropic::Beta::Bedrock::BedrockMemoryStoreListParams.dump_request(params)
            query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
            @client.request(
              qualifiers: {beta: "true", bedrock: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::MEMORY_STORES_LIST,
              span_route: "/v1/memory_stores",
              span_query: %w[created_at[gte] created_at[lte] created_by_me include_archived limit page],
              method: :get,
              path: "v1/memory_stores",
              query: query.transform_keys(
                created_at_gte: "created_at[gte]",
                created_at_lte: "created_at[lte]"
              ),
              headers: parsed.except(*query_params).transform_keys(betas: "anthropic-beta"),
              page: Anthropic::Internal::PageCursor,
              model: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreListItem,
              options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
            )
          end

          # Delete a Memory Store
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Bedrock::BedrockMemoryStoreDeleteParams} for more
          # details.
          #
          # @overload delete(memory_store_id, betas: nil, request_options: {})
          #
          # @param memory_store_id [String] The ID of the memory store to delete (`memstore_...`). Deleting a store can't be
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Models::Beta::BetaManagedAgentsDeletedMemoryStore]
          #
          # @see Anthropic::Models::Beta::Bedrock::BedrockMemoryStoreDeleteParams
          def delete(memory_store_id, params = {})
            parsed, options =
              Anthropic::Beta::Bedrock::BedrockMemoryStoreDeleteParams.dump_request(params, :memory_store_id)
            @client.request(
              qualifiers: {beta: "true", bedrock: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::MEMORY_STORES_DELETE,
              span_attributes: {"gen_ai.memory.store.id" => memory_store_id},
              span_route: "/v1/memory_stores/{memory_store_id}",
              method: :delete,
              path: ["v1/memory_stores/%1$s", memory_store_id],
              headers: parsed.transform_keys(betas: "anthropic-beta"),
              model: Anthropic::Beta::BetaManagedAgentsDeletedMemoryStore,
              options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
            )
          end

          # Archive a Memory Store
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Bedrock::BedrockMemoryStoreArchiveParams} for more
          # details.
          #
          # @overload archive(memory_store_id, betas: nil, request_options: {})
          #
          # @param memory_store_id [String] The ID of the memory store to archive (`memstore_...`). Archiving can't be undon
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStore]
          #
          # @see Anthropic::Models::Beta::Bedrock::BedrockMemoryStoreArchiveParams
          def archive(memory_store_id, params = {})
            parsed, options =
              Anthropic::Beta::Bedrock::BedrockMemoryStoreArchiveParams.dump_request(params, :memory_store_id)
            @client.request(
              qualifiers: {beta: "true", bedrock: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::MEMORY_STORES_ARCHIVE,
              span_attributes: {"gen_ai.memory.store.id" => memory_store_id},
              span_route: "/v1/memory_stores/{memory_store_id}/archive",
              method: :post,
              path: ["v1/memory_stores/%1$s/archive", memory_store_id],
              headers: parsed.transform_keys(betas: "anthropic-beta"),
              model: Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStore,
              options: {extra_headers: {"anthropic-beta" => "managed-agents-2026-04-01"}, **options}
            )
          end

          # @api private
          #
          # @param client [Anthropic::Client]
          def initialize(client:)
            @client = client
            @memories = Anthropic::Resources::Beta::Bedrock::BedrockMemoryStores::BedrockMemories.new(client: client)
            @memory_versions =
              Anthropic::Resources::Beta::Bedrock::BedrockMemoryStores::BedrockMemoryVersions.new(client: client)
          end
        end
      end
    end
  end
end
