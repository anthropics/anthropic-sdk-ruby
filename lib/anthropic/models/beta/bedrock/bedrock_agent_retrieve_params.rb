# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        # @see Anthropic::Resources::Beta::Bedrock::BedrockAgents#retrieve
        class BedrockAgentRetrieveParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          # @!attribute agent_id
          #   Unique identifier of the agent to retrieve.
          #
          #   @return [String]
          required :agent_id, String

          # @!attribute version
          #   Agent version. Omit for the most recent version. Must be at least 1 if
          #   specified.
          #
          #   @return [Integer, nil]
          optional :version, Integer

          # @!attribute betas
          #   This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          #   header.
          #
          #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
          optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

          # @!method initialize(agent_id:, version: nil, betas: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BedrockAgentRetrieveParams} for more details.
          #
          #   @param agent_id [String] Unique identifier of the agent to retrieve.
          #
          #   @param version [Integer] Agent version. Omit for the most recent version. Must be at least 1 if specified
          #
          #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          #
          #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
