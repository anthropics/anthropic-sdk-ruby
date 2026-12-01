# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        # @see Anthropic::Resources::Beta::Bedrock::BedrockMemoryStores#create
        class BedrockMemoryStoreCreateParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          # @!attribute name
          #   The name of the memory store, 1 to 255 characters long, without control
          #   characters. Names don't have to be unique. Shown to the agent in sessions that
          #   attach the store.
          #
          #   @return [String]
          required :name, String

          # @!attribute backend
          #   Where the store's memories are kept. Omitted and null mean
          #   `{"type": "managed"}`. Can't be changed after create.
          #
          #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsManagedMemoryStoreBackend, nil]
          optional :backend,
                   -> {
                     Anthropic::Beta::Bedrock::BetaManagedAgentsManagedMemoryStoreBackend
                   },
                   nil?: true

          # @!attribute description
          #   Free-text description of what the store contains, up to 1,024 characters. Shown
          #   to the agent in sessions that attach the store, so word it to be useful to the
          #   agent.
          #
          #   @return [String, nil]
          optional :description, String

          # @!attribute metadata
          #   Key-value pairs for your own use. At most 16 pairs, keys up to 64 characters,
          #   values up to 512 characters.
          #
          #   @return [Hash{Symbol=>String}, nil]
          optional :metadata, Anthropic::Internal::Type::HashOf[String]

          # @!attribute betas
          #   This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          #   header.
          #
          #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
          optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

          # @!method initialize(name:, backend: nil, description: nil, metadata: nil, betas: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BedrockMemoryStoreCreateParams} for more
          #   details.
          #
          #   @param name [String] The name of the memory store, 1 to 255 characters long, without control characte
          #
          #   @param backend [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsManagedMemoryStoreBackend, nil] Where the store's memories are kept. Omitted and null mean `{"type": "managed"}`
          #
          #   @param description [String] Free-text description of what the store contains, up to 1,024 characters. Shown
          #
          #   @param metadata [Hash{Symbol=>String}] Key-value pairs for your own use. At most 16 pairs, keys up to 64 characters, va
          #
          #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          #
          #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
