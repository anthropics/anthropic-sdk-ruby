# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module MemoryStores
          # @see Anthropic::Resources::Beta::Bedrock::BedrockMemoryStores::BedrockMemoryVersions#list
          class BedrockMemoryVersionListParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            # @!attribute memory_store_id
            #   The ID of the memory store whose version history to list (`memstore_...`).
            #
            #   @return [String]
            required :memory_store_id, String

            # @!attribute created_at_gte
            #   Return versions created at or after this time (inclusive).
            #
            #   @return [Time, nil]
            optional :created_at_gte, Time

            # @!attribute created_at_lte
            #   Return versions created at or before this time (inclusive).
            #
            #   @return [Time, nil]
            optional :created_at_lte, Time

            # @!attribute created_by_me
            #   When true, returns only versions that the caller wrote through the API. Default:
            #   false.
            #
            #   @return [Boolean, nil]
            optional :created_by_me, Anthropic::Internal::Type::Boolean

            # @!attribute limit
            #   The maximum number of versions to return per page, from 1 to 100. Defaults
            #   to 20. With `view=full`, a page holds at most 20 versions.
            #
            #   @return [Integer, nil]
            optional :limit, Integer

            # @!attribute memory_id
            #   Return only versions of the memory with this ID (`mem_...`). The filter follows
            #   renames and still works after the memory is deleted.
            #
            #   @return [String, nil]
            optional :memory_id, String

            # @!attribute operation
            #   Return only versions that record this kind of change.
            #
            #   @return [Symbol, Anthropic::Models::Beta::MemoryStores::BetaManagedAgentsMemoryVersionOperation, nil]
            optional :operation,
                     enum: -> { Anthropic::Beta::MemoryStores::BetaManagedAgentsMemoryVersionOperation }

            # @!attribute page
            #   Opaque pagination cursor from a previous response.
            #
            #   @return [String, nil]
            optional :page, String

            # @!attribute session_id
            #   Return only versions that an agent of the session with this ID wrote.
            #
            #   @return [String, nil]
            optional :session_id, String

            # @!attribute session_thread_id
            #   Return only versions that the agent of the thread with this ID wrote.
            #
            #   @return [String, nil]
            optional :session_thread_id, String

            # @!attribute tool_use_id
            #   Return only the version that the tool call with this `agent.tool_use` event ID
            #   appended, if it appended one.
            #
            #   @return [String, nil]
            optional :tool_use_id, String

            # @!attribute view
            #   Whether a `memory` or `memory_version` in the response includes its `content`.
            #   Defaults to `full` on retrieve operations and to `basic` on list, create, and
            #   update operations.
            #
            #   With `full`, list operations return at most 20 items per page.
            #
            #   @return [Symbol, Anthropic::Models::Beta::MemoryStores::BetaManagedAgentsMemoryView, nil]
            optional :view, enum: -> { Anthropic::Beta::MemoryStores::BetaManagedAgentsMemoryView }

            # @!attribute betas
            #   This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            #   header.
            #
            #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
            optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

            # @!method initialize(memory_store_id:, created_at_gte: nil, created_at_lte: nil, created_by_me: nil, limit: nil, memory_id: nil, operation: nil, page: nil, session_id: nil, session_thread_id: nil, tool_use_id: nil, view: nil, betas: nil, request_options: {})
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Bedrock::MemoryStores::BedrockMemoryVersionListParams}
            #   for more details.
            #
            #   @param memory_store_id [String] The ID of the memory store whose version history to list (`memstore_...`).
            #
            #   @param created_at_gte [Time] Return versions created at or after this time (inclusive).
            #
            #   @param created_at_lte [Time] Return versions created at or before this time (inclusive).
            #
            #   @param created_by_me [Boolean] When true, returns only versions that the caller wrote through the API. Default:
            #
            #   @param limit [Integer] The maximum number of versions to return per page, from 1 to 100. Defaults to 20
            #
            #   @param memory_id [String] Return only versions of the memory with this ID (`mem_...`). The filter follows
            #
            #   @param operation [Symbol, Anthropic::Models::Beta::MemoryStores::BetaManagedAgentsMemoryVersionOperation] Return only versions that record this kind of change.
            #
            #   @param page [String] Opaque pagination cursor from a previous response.
            #
            #   @param session_id [String] Return only versions that an agent of the session with this ID wrote.
            #
            #   @param session_thread_id [String] Return only versions that the agent of the thread with this ID wrote.
            #
            #   @param tool_use_id [String] Return only the version that the tool call with this `agent.tool_use` event ID a
            #
            #   @param view [Symbol, Anthropic::Models::Beta::MemoryStores::BetaManagedAgentsMemoryView] Whether a `memory` or `memory_version` in the response includes its `content`. D
            #
            #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            #
            #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
          end
        end
      end
    end
  end
end
