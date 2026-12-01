# typed: strong

module Anthropic
  module Resources
    class Beta
      class Bedrock
        class BedrockMemoryStores
          sig do
            returns(
              Anthropic::Resources::Beta::Bedrock::BedrockMemoryStores::BedrockMemories
            )
          end
          attr_reader :memories

          sig do
            returns(
              Anthropic::Resources::Beta::Bedrock::BedrockMemoryStores::BedrockMemoryVersions
            )
          end
          attr_reader :memory_versions

          # Create a Memory Store
          sig do
            params(
              name: String,
              backend:
                T.nilable(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsManagedMemoryStoreBackend::OrHash
                ),
              description: String,
              metadata: T::Hash[Symbol, String],
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStore
            )
          end
          def create(
            # Body param: The name of the memory store, 1 to 255 characters long, without
            # control characters. Names don't have to be unique. Shown to the agent in
            # sessions that attach the store.
            name:,
            # Body param: Where the store's memories are kept. Omitted and null mean
            # `{"type": "managed"}`. Can't be changed after create.
            backend: nil,
            # Body param: Free-text description of what the store contains, up to 1,024
            # characters. Shown to the agent in sessions that attach the store, so word it to
            # be useful to the agent.
            description: nil,
            # Body param: Key-value pairs for your own use. At most 16 pairs, keys up to 64
            # characters, values up to 512 characters.
            metadata: nil,
            # Header param: This endpoint is in beta: requests must send
            # `managed-agents-2026-04-01` in this header.
            betas: nil,
            request_options: {}
          )
          end

          # Retrieve a Memory Store
          sig do
            params(
              memory_store_id: String,
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStore
            )
          end
          def retrieve(
            # The ID of the memory store to retrieve (`memstore_...`).
            memory_store_id,
            # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            # header.
            betas: nil,
            request_options: {}
          )
          end

          # Update a Memory Store
          sig do
            params(
              memory_store_id: String,
              description: T.nilable(String),
              metadata: T.nilable(T::Hash[Symbol, T.nilable(String)]),
              name: T.nilable(String),
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStore
            )
          end
          def update(
            # Path param: The ID of the memory store to update (`memstore_...`). The request
            # fails with HTTP status 400 if the store is archived.
            memory_store_id,
            # Body param: New description for the store, up to 1,024 characters. Pass an empty
            # string to clear it.
            description: nil,
            # Body param: Changes to apply to the memory store's metadata. Keys you leave out
            # keep their values.
            #
            # Set a key to a string to add or replace it, or to `null` to remove it. After the
            # change, the metadata can hold at most 16 key-value pairs. Keys are 1 to 64
            # characters long and values at most 512 characters.
            metadata: nil,
            # Body param: The new name of the memory store, 1 to 255 characters long, without
            # control characters.
            #
            # Sessions created after the change use the new name for the store's directory
            # under `/mnt/memory/`.
            name: nil,
            # Header param: This endpoint is in beta: requests must send
            # `managed-agents-2026-04-01` in this header.
            betas: nil,
            request_options: {}
          )
          end

          # List Memory Stores
          sig do
            params(
              created_at_gte: Time,
              created_at_lte: Time,
              created_by_me: T::Boolean,
              include_archived: T::Boolean,
              limit: Integer,
              page: String,
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(
              Anthropic::Internal::PageCursor[
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreListItem
              ]
            )
          end
          def list(
            # Query param: Return only memory stores created at or after this time
            # (inclusive).
            created_at_gte: nil,
            # Query param: Return only memory stores created at or before this time.
            created_at_lte: nil,
            # Query param: When true, returns only memory stores that the caller created.
            # Default: false.
            created_by_me: nil,
            # Query param: Include archived stores in results. Defaults to false.
            include_archived: nil,
            # Query param: Maximum number of stores to return per page. Default 20,
            # maximum 100.
            limit: nil,
            # Query param: Opaque pagination cursor from a previous response. It doesn't carry
            # filters: resend them with every request.
            page: nil,
            # Header param: This endpoint is in beta: requests must send
            # `managed-agents-2026-04-01` in this header.
            betas: nil,
            request_options: {}
          )
          end

          # Delete a Memory Store
          sig do
            params(
              memory_store_id: String,
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(Anthropic::Beta::BetaManagedAgentsDeletedMemoryStore)
          end
          def delete(
            # The ID of the memory store to delete (`memstore_...`). Deleting a store can't be
            # undone, and no other store can take its ID.
            memory_store_id,
            # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            # header.
            betas: nil,
            request_options: {}
          )
          end

          # Archive a Memory Store
          sig do
            params(
              memory_store_id: String,
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStore
            )
          end
          def archive(
            # The ID of the memory store to archive (`memstore_...`). Archiving can't be
            # undone. Archiving a store that is already archived returns it unchanged.
            memory_store_id,
            # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            # header.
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
