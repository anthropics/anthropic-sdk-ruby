# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # @see Anthropic::Resources::Beta::Organization::ConnectorRequests#deny
        class ConnectorRequestDenyParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          # @!attribute directory_connector_id
          #   ID of the connector's listing in the connector directory (prefixed `mcpd_`), the
          #   same ID as `directory_connector.id` on Connector Requests and Connector Request
          #   Blocks.
          #
          #   @return [String]
          required :directory_connector_id, String

          # @!attribute block
          #   Also set a Connector Request Block on the connector, so that members can no
          #   longer ask for it. Defaults to `false`.
          #
          #   @return [Boolean, nil]
          optional :block, Anthropic::Internal::Type::Boolean

          # @!attribute betas
          #   This endpoint is in beta: requests must send `ce-connectors-2026-09-16` in this
          #   header.
          #
          #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
          optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

          # @!method initialize(directory_connector_id:, block: nil, betas: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::ConnectorRequestDenyParams} for more
          #   details.
          #
          #   @param directory_connector_id [String] ID of the connector's listing in the connector directory (prefixed `mcpd_`), the
          #
          #   @param block [Boolean] Also set a Connector Request Block on the connector, so that members can no long
          #
          #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `ce-connectors-2026-09-16` in this
          #
          #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
