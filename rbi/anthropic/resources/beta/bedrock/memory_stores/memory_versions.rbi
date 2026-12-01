# typed: strong

module Anthropic
  module Resources
    class Beta
      class Bedrock
        class BedrockMemoryStores
          class BedrockMemoryVersions
            # Retrieve a Memory Version
            sig do
              params(
                memory_version_id: String,
                memory_store_id: String,
                view:
                  Anthropic::Beta::MemoryStores::BetaManagedAgentsMemoryView::OrSymbol,
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(
                Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryVersion
              )
            end
            def retrieve(
              # Path param: The ID of the memory version to retrieve (`memver_...`).
              memory_version_id,
              # Path param: The ID of the memory store that holds the version (`memstore_...`).
              memory_store_id:,
              # Query param: Whether a `memory` or `memory_version` in the response includes its
              # `content`. Defaults to `full` on retrieve operations and to `basic` on list,
              # create, and update operations.
              #
              # With `full`, list operations return at most 20 items per page.
              view: nil,
              # Header param: This endpoint is in beta: requests must send
              # `managed-agents-2026-04-01` in this header.
              betas: nil,
              request_options: {}
            )
            end

            # List Memory Versions
            sig do
              params(
                memory_store_id: String,
                created_at_gte: Time,
                created_at_lte: Time,
                created_by_me: T::Boolean,
                limit: Integer,
                memory_id: String,
                operation:
                  Anthropic::Beta::MemoryStores::BetaManagedAgentsMemoryVersionOperation::OrSymbol,
                page: String,
                session_id: String,
                session_thread_id: String,
                tool_use_id: String,
                view:
                  Anthropic::Beta::MemoryStores::BetaManagedAgentsMemoryView::OrSymbol,
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(
                Anthropic::Internal::PageCursor[
                  Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryVersion
                ]
              )
            end
            def list(
              # Path param: The ID of the memory store whose version history to list
              # (`memstore_...`).
              memory_store_id,
              # Query param: Return versions created at or after this time (inclusive).
              created_at_gte: nil,
              # Query param: Return versions created at or before this time (inclusive).
              created_at_lte: nil,
              # Query param: When true, returns only versions that the caller wrote through the
              # API. Default: false.
              created_by_me: nil,
              # Query param: The maximum number of versions to return per page, from 1 to 100.
              # Defaults to 20. With `view=full`, a page holds at most 20 versions.
              limit: nil,
              # Query param: Return only versions of the memory with this ID (`mem_...`). The
              # filter follows renames and still works after the memory is deleted.
              memory_id: nil,
              # Query param: Return only versions that record this kind of change.
              operation: nil,
              # Query param: Opaque pagination cursor from a previous response.
              page: nil,
              # Query param: Return only versions that an agent of the session with this ID
              # wrote.
              session_id: nil,
              # Query param: Return only versions that the agent of the thread with this ID
              # wrote.
              session_thread_id: nil,
              # Query param: Return only the version that the tool call with this
              # `agent.tool_use` event ID appended, if it appended one.
              tool_use_id: nil,
              # Query param: Whether a `memory` or `memory_version` in the response includes its
              # `content`. Defaults to `full` on retrieve operations and to `basic` on list,
              # create, and update operations.
              #
              # With `full`, list operations return at most 20 items per page.
              view: nil,
              # Header param: This endpoint is in beta: requests must send
              # `managed-agents-2026-04-01` in this header.
              betas: nil,
              request_options: {}
            )
            end

            # Redact a Memory Version
            sig do
              params(
                memory_version_id: String,
                memory_store_id: String,
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(
                Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryVersion
              )
            end
            def redact(
              # Path param: The ID of the memory version to redact (`memver_...`).
              memory_version_id,
              # Path param: The ID of the memory store that holds the version (`memstore_...`).
              memory_store_id:,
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
