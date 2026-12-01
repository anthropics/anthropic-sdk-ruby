# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          # @see Anthropic::Resources::Beta::Bedrock::BedrockSessions::BedrockThreads#list
          class BedrockThreadListParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            # @!attribute session_id
            #   Session ID to list threads for.
            #
            #   @return [String]
            required :session_id, String

            # @!attribute limit
            #   Maximum results per page, from 1 to 1000. The default is not fixed, so send this
            #   field if you need a known page size.
            #
            #   @return [Integer, nil]
            optional :limit, Integer

            # @!attribute page
            #   Opaque pagination cursor from a previous response's `next_page`. Forward-only.
            #
            #   @return [String, nil]
            optional :page, String

            # @!attribute betas
            #   This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            #   header.
            #
            #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
            optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

            # @!method initialize(session_id:, limit: nil, page: nil, betas: nil, request_options: {})
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Bedrock::Sessions::BedrockThreadListParams} for more
            #   details.
            #
            #   @param session_id [String] Session ID to list threads for.
            #
            #   @param limit [Integer] Maximum results per page, from 1 to 1000. The default is not fixed, so send this
            #
            #   @param page [String] Opaque pagination cursor from a previous response's `next_page`. Forward-only.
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
