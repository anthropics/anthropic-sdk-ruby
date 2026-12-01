# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module MemoryStores
          # @see Anthropic::Resources::Beta::Bedrock::BedrockMemoryStores::BedrockMemories#create
          class BedrockMemoryCreateParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            # @!attribute memory_store_id
            #   The ID of the memory store to create the memory in (`memstore_...`).
            #
            #   @return [String]
            required :memory_store_id, String

            # @!attribute content
            #   The UTF-8 text content of the new memory. Pass `""` to create an empty memory.
            #
            #   The maximum size is 100 kB (102,400 bytes).
            #
            #   @return [String, nil]
            required :content, String, nil?: true

            # @!attribute path
            #   The path of the new memory, such as `/projects/foo/notes.md`. Paths are
            #   case-sensitive.
            #
            #   A path starts with `/` and has 1 to 20 segments. A segment can't be empty and
            #   can't be `.` or `..`. A path can't contain control characters, format
            #   characters, or the line and paragraph separators U+2028 and U+2029. It must be
            #   in Unicode Normalization Form C and at most 1,024 bytes long.
            #
            #   @return [String]
            required :path, String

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

            # @!method initialize(memory_store_id:, content:, path:, view: nil, betas: nil, request_options: {})
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Bedrock::MemoryStores::BedrockMemoryCreateParams} for
            #   more details.
            #
            #   @param memory_store_id [String] The ID of the memory store to create the memory in (`memstore_...`).
            #
            #   @param content [String, nil] The UTF-8 text content of the new memory. Pass `""` to create an empty memory.
            #
            #   @param path [String] The path of the new memory, such as `/projects/foo/notes.md`. Paths are case-sen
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
