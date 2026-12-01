# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module MemoryStores
          class BedrockMemoryVersionListParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::MemoryStores::BedrockMemoryVersionListParams,
                  Anthropic::Internal::AnyHash
                )
              end

            # The ID of the memory store whose version history to list (`memstore_...`).
            sig { returns(String) }
            attr_accessor :memory_store_id

            # Return versions created at or after this time (inclusive).
            sig { returns(T.nilable(Time)) }
            attr_reader :created_at_gte

            sig { params(created_at_gte: Time).void }
            attr_writer :created_at_gte

            # Return versions created at or before this time (inclusive).
            sig { returns(T.nilable(Time)) }
            attr_reader :created_at_lte

            sig { params(created_at_lte: Time).void }
            attr_writer :created_at_lte

            # When true, returns only versions that the caller wrote through the API. Default:
            # false.
            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :created_by_me

            sig { params(created_by_me: T::Boolean).void }
            attr_writer :created_by_me

            # The maximum number of versions to return per page, from 1 to 100. Defaults
            # to 20. With `view=full`, a page holds at most 20 versions.
            sig { returns(T.nilable(Integer)) }
            attr_reader :limit

            sig { params(limit: Integer).void }
            attr_writer :limit

            # Return only versions of the memory with this ID (`mem_...`). The filter follows
            # renames and still works after the memory is deleted.
            sig { returns(T.nilable(String)) }
            attr_reader :memory_id

            sig { params(memory_id: String).void }
            attr_writer :memory_id

            # Return only versions that record this kind of change.
            sig do
              returns(
                T.nilable(
                  Anthropic::Beta::MemoryStores::BetaManagedAgentsMemoryVersionOperation::OrSymbol
                )
              )
            end
            attr_reader :operation

            sig do
              params(
                operation:
                  Anthropic::Beta::MemoryStores::BetaManagedAgentsMemoryVersionOperation::OrSymbol
              ).void
            end
            attr_writer :operation

            # Opaque pagination cursor from a previous response.
            sig { returns(T.nilable(String)) }
            attr_reader :page

            sig { params(page: String).void }
            attr_writer :page

            # Return only versions that an agent of the session with this ID wrote.
            sig { returns(T.nilable(String)) }
            attr_reader :session_id

            sig { params(session_id: String).void }
            attr_writer :session_id

            # Return only versions that the agent of the thread with this ID wrote.
            sig { returns(T.nilable(String)) }
            attr_reader :session_thread_id

            sig { params(session_thread_id: String).void }
            attr_writer :session_thread_id

            # Return only the version that the tool call with this `agent.tool_use` event ID
            # appended, if it appended one.
            sig { returns(T.nilable(String)) }
            attr_reader :tool_use_id

            sig { params(tool_use_id: String).void }
            attr_writer :tool_use_id

            # Whether a `memory` or `memory_version` in the response includes its `content`.
            # Defaults to `full` on retrieve operations and to `basic` on list, create, and
            # update operations.
            #
            # With `full`, list operations return at most 20 items per page.
            sig do
              returns(
                T.nilable(
                  Anthropic::Beta::MemoryStores::BetaManagedAgentsMemoryView::OrSymbol
                )
              )
            end
            attr_reader :view

            sig do
              params(
                view:
                  Anthropic::Beta::MemoryStores::BetaManagedAgentsMemoryView::OrSymbol
              ).void
            end
            attr_writer :view

            # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            # header.
            sig do
              returns(
                T.nilable(
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
                )
              )
            end
            attr_reader :betas

            sig do
              params(
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
              ).void
            end
            attr_writer :betas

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
              ).returns(T.attached_class)
            end
            def self.new(
              # The ID of the memory store whose version history to list (`memstore_...`).
              memory_store_id:,
              # Return versions created at or after this time (inclusive).
              created_at_gte: nil,
              # Return versions created at or before this time (inclusive).
              created_at_lte: nil,
              # When true, returns only versions that the caller wrote through the API. Default:
              # false.
              created_by_me: nil,
              # The maximum number of versions to return per page, from 1 to 100. Defaults
              # to 20. With `view=full`, a page holds at most 20 versions.
              limit: nil,
              # Return only versions of the memory with this ID (`mem_...`). The filter follows
              # renames and still works after the memory is deleted.
              memory_id: nil,
              # Return only versions that record this kind of change.
              operation: nil,
              # Opaque pagination cursor from a previous response.
              page: nil,
              # Return only versions that an agent of the session with this ID wrote.
              session_id: nil,
              # Return only versions that the agent of the thread with this ID wrote.
              session_thread_id: nil,
              # Return only the version that the tool call with this `agent.tool_use` event ID
              # appended, if it appended one.
              tool_use_id: nil,
              # Whether a `memory` or `memory_version` in the response includes its `content`.
              # Defaults to `full` on retrieve operations and to `basic` on list, create, and
              # update operations.
              #
              # With `full`, list operations return at most 20 items per page.
              view: nil,
              # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
              # header.
              betas: nil,
              request_options: {}
            )
            end

            sig do
              override.returns(
                {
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
                  request_options: Anthropic::RequestOptions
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
