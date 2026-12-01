# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        # @see Anthropic::Resources::Beta::Bedrock::BedrockMemoryStores#list
        class BedrockMemoryStoreListParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          # @!attribute created_at_gte
          #   Return only memory stores created at or after this time (inclusive).
          #
          #   @return [Time, nil]
          optional :created_at_gte, Time

          # @!attribute created_at_lte
          #   Return only memory stores created at or before this time.
          #
          #   @return [Time, nil]
          optional :created_at_lte, Time

          # @!attribute created_by_me
          #   When true, returns only memory stores that the caller created. Default: false.
          #
          #   @return [Boolean, nil]
          optional :created_by_me, Anthropic::Internal::Type::Boolean

          # @!attribute include_archived
          #   Include archived stores in results. Defaults to false.
          #
          #   @return [Boolean, nil]
          optional :include_archived, Anthropic::Internal::Type::Boolean

          # @!attribute limit
          #   Maximum number of stores to return per page. Default 20, maximum 100.
          #
          #   @return [Integer, nil]
          optional :limit, Integer

          # @!attribute page
          #   Opaque pagination cursor from a previous response. It doesn't carry filters:
          #   resend them with every request.
          #
          #   @return [String, nil]
          optional :page, String

          # @!attribute betas
          #   This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          #   header.
          #
          #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
          optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

          # @!method initialize(created_at_gte: nil, created_at_lte: nil, created_by_me: nil, include_archived: nil, limit: nil, page: nil, betas: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BedrockMemoryStoreListParams} for more
          #   details.
          #
          #   @param created_at_gte [Time] Return only memory stores created at or after this time (inclusive).
          #
          #   @param created_at_lte [Time] Return only memory stores created at or before this time.
          #
          #   @param created_by_me [Boolean] When true, returns only memory stores that the caller created. Default: false.
          #
          #   @param include_archived [Boolean] Include archived stores in results. Defaults to false.
          #
          #   @param limit [Integer] Maximum number of stores to return per page. Default 20, maximum 100.
          #
          #   @param page [String] Opaque pagination cursor from a previous response. It doesn't carry filters: res
          #
          #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          #
          #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
