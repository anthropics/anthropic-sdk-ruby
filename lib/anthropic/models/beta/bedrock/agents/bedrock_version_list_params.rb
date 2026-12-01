# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Agents
          # @see Anthropic::Resources::Beta::Bedrock::BedrockAgents::BedrockVersions#list
          class BedrockVersionListParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            # @!attribute agent_id
            #   Agent ID to list versions for.
            #
            #   @return [String]
            required :agent_id, String

            # @!attribute limit
            #   Maximum results per page. Default 20, maximum 100.
            #
            #   @return [Integer, nil]
            optional :limit, Integer

            # @!attribute page
            #   Opaque pagination cursor.
            #
            #   @return [String, nil]
            optional :page, String

            # @!attribute betas
            #   This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            #   header.
            #
            #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
            optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

            # @!method initialize(agent_id:, limit: nil, page: nil, betas: nil, request_options: {})
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Bedrock::Agents::BedrockVersionListParams} for more
            #   details.
            #
            #   @param agent_id [String] Agent ID to list versions for.
            #
            #   @param limit [Integer] Maximum results per page. Default 20, maximum 100.
            #
            #   @param page [String] Opaque pagination cursor.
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
