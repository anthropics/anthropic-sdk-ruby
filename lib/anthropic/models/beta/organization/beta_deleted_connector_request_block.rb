# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # @see Anthropic::Resources::Beta::Organization::ConnectorRequestBlocks#delete
        class BetaDeletedConnectorRequestBlock < Anthropic::Internal::Type::BaseModel
          # @!attribute directory_connector_id
          #   The directory connector whose block was removed (prefixed `mcpd_`).
          #
          #   @return [String]
          required :directory_connector_id, String

          # @!attribute type
          #   Object type. Always `connector_request_block_deleted`.
          #
          #   @return [Symbol, :connector_request_block_deleted]
          required :type, const: :connector_request_block_deleted

          # @!method initialize(directory_connector_id:, type: :connector_request_block_deleted)
          #   @param directory_connector_id [String] The directory connector whose block was removed (prefixed `mcpd_`).
          #
          #   @param type [Symbol, :connector_request_block_deleted] Object type. Always `connector_request_block_deleted`.
        end
      end
    end
  end
end
