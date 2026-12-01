# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module MemoryStores
          # @see Anthropic::Resources::Beta::Bedrock::BedrockMemoryStores::BedrockMemories#update
          class BedrockMemoryUpdateParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            # @!attribute memory_store_id
            #   The ID of the memory store that holds the memory (`memstore_...`).
            #
            #   @return [String]
            required :memory_store_id, String

            # @!attribute memory_id
            #   The ID of the memory to update (`mem_...`).
            #
            #   @return [String]
            required :memory_id, String

            # @!attribute view
            #   Whether a `memory` or `memory_version` in the response includes its `content`.
            #   Defaults to `full` on retrieve operations and to `basic` on list, create, and
            #   update operations.
            #
            #   With `full`, list operations return at most 20 items per page.
            #
            #   @return [Symbol, Anthropic::Models::Beta::MemoryStores::BetaManagedAgentsMemoryView, nil]
            optional :view, enum: -> { Anthropic::Beta::MemoryStores::BetaManagedAgentsMemoryView }

            # @!attribute content
            #   New UTF-8 text content for the memory. Maximum 100 kB (102,400 bytes). Omit to
            #   leave the content unchanged (e.g., for a rename-only update).
            #
            #   @return [String, nil]
            optional :content, String, nil?: true

            # @!attribute path
            #   The new path of the memory, which renames it. Omit it to keep the current path.
            #
            #   The memory keeps its `id`. A path starts with `/` and has 1 to 20 segments. A
            #   segment can't be empty and can't be `.` or `..`. A path can't contain control
            #   characters, format characters, or the line and paragraph separators U+2028 and
            #   U+2029. It must be in Unicode Normalization Form C and at most 1,024 bytes long.
            #   Paths are case-sensitive.
            #
            #   @return [String, nil]
            optional :path, String, nil?: true

            # @!attribute precondition
            #   The condition that the memory must meet for the update to apply. Omit it to
            #   update unconditionally.
            #
            #   If the condition fails, the request fails with HTTP status 409.
            #
            #   @return [Anthropic::Models::Beta::MemoryStores::BetaManagedAgentsPrecondition, nil]
            optional :precondition, -> { Anthropic::Beta::MemoryStores::BetaManagedAgentsPrecondition }

            # @!attribute betas
            #   This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            #   header.
            #
            #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
            optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

            # @!method initialize(memory_store_id:, memory_id:, view: nil, content: nil, path: nil, precondition: nil, betas: nil, request_options: {})
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Bedrock::MemoryStores::BedrockMemoryUpdateParams} for
            #   more details.
            #
            #   @param memory_store_id [String] The ID of the memory store that holds the memory (`memstore_...`).
            #
            #   @param memory_id [String] The ID of the memory to update (`mem_...`).
            #
            #   @param view [Symbol, Anthropic::Models::Beta::MemoryStores::BetaManagedAgentsMemoryView] Whether a `memory` or `memory_version` in the response includes its `content`. D
            #
            #   @param content [String, nil] New UTF-8 text content for the memory. Maximum 100 kB (102,400 bytes). Omit to l
            #
            #   @param path [String, nil] The new path of the memory, which renames it. Omit it to keep the current path.
            #
            #   @param precondition [Anthropic::Models::Beta::MemoryStores::BetaManagedAgentsPrecondition] The condition that the memory must meet for the update to apply. Omit it to upda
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
