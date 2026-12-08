# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # @see Anthropic::Resources::Beta::Organization::ConnectorRequestBlocks#retrieve
        class BetaConnectorRequestBlock < Anthropic::Internal::Type::BaseModel
          # @!attribute created_at
          #   RFC 3339 datetime string: when the block was last set. Setting a block through
          #   this API when one is already present does not change it, and an owner who
          #   declines the connector with a block again in claude.ai moves it.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute directory_connector
          #   The blocked directory connector. When the connector directory does not show the
          #   listing to the organization, only `id` is set.
          #
          #   @return [Anthropic::Models::Beta::Organization::BetaDirectoryConnector]
          required :directory_connector, -> { Anthropic::Beta::Organization::BetaDirectoryConnector }

          # @!attribute type
          #   Object type. Always `connector_request_block`.
          #
          #   @return [Symbol, :connector_request_block]
          required :type, const: :connector_request_block

          # @!method initialize(created_at:, directory_connector:, type: :connector_request_block)
          #   Stops the organization's members from asking for one directory connector. It has
          #   no ID of its own and is addressed by `directory_connector.id`.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::BetaConnectorRequestBlock} for more
          #   details.
          #
          #   @param created_at [Time] RFC 3339 datetime string: when the block was last set. Setting a block through t
          #
          #   @param directory_connector [Anthropic::Models::Beta::Organization::BetaDirectoryConnector] The blocked directory connector. When the connector directory does not show the
          #
          #   @param type [Symbol, :connector_request_block] Object type. Always `connector_request_block`.
        end
      end
    end
  end
end
