# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module MemoryStores
          # @see Anthropic::Resources::Beta::Bedrock::BedrockMemoryStores::BedrockMemories#retrieve
          class BedrockMemoryRetrieveParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            # @!attribute memory_store_id
            #   The ID of the memory store that holds the memory (`memstore_...`).
            #
            #   @return [String]
            required :memory_store_id, String

            # @!attribute memory_id
            #   The ID of the memory to retrieve (`mem_...`).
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

            # @!attribute betas
            #   This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            #   header.
            #
            #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
            optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

            # @!method initialize(memory_store_id:, memory_id:, view: nil, betas: nil, request_options: {})
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Bedrock::MemoryStores::BedrockMemoryRetrieveParams}
            #   for more details.
            #
            #   @param memory_store_id [String] The ID of the memory store that holds the memory (`memstore_...`).
            #
            #   @param memory_id [String] The ID of the memory to retrieve (`mem_...`).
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
