# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaDirectoryConnector < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   Tagged ID of the directory listing (`mcpd_` prefix). The same for every
          #   organization; distinct from the `mcpsrv_` ID an organization's enabled connector
          #   has.
          #
          #   @return [String]
          required :id, String

          # @!attribute description
          #   The listing's one-line description; null when the listing gives none, or once
          #   delisted.
          #
          #   @return [String, nil]
          required :description, String, nil?: true

          # @!attribute directory_url
          #   The listing's page in the connector directory on claude.ai; null when the
          #   listing has no page yet, or once delisted.
          #
          #   @return [String, nil]
          required :directory_url, String, nil?: true

          # @!attribute name
          #   The listing's display name as members see it; when the directory no longer lists
          #   the connector, the name it last gave it, or null.
          #
          #   @return [String, nil]
          required :name, String, nil?: true

          # @!attribute type
          #   Object type. Always `directory_connector`.
          #
          #   @return [Symbol, :directory_connector]
          required :type, const: :directory_connector

          # @!attribute url
          #   The origin (scheme://host[:port]) of the server's URL, never its path or query;
          #   null when the listing has no fixed URL (none, or one chosen at enable time), or
          #   once delisted.
          #
          #   @return [String, nil]
          required :url, String, nil?: true

          # @!method initialize(id:, description:, directory_url:, name:, url:, type: :directory_connector)
          #   A connector's listing in the connector directory, embedded to identify a
          #   Connector Request, a Connector Request Block or the listing a Connector was
          #   added from. Not a resource of this API.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::BetaDirectoryConnector} for more
          #   details.
          #
          #   @param id [String] Tagged ID of the directory listing (`mcpd_` prefix). The same for every organiza
          #
          #   @param description [String, nil] The listing's one-line description; null when the listing gives none, or once de
          #
          #   @param directory_url [String, nil] The listing's page in the connector directory on claude.ai; null when the listin
          #
          #   @param name [String, nil] The listing's display name as members see it; when the directory no longer lists
          #
          #   @param url [String, nil] The origin (scheme://host[:port]) of the server's URL, never its path or query;
          #
          #   @param type [Symbol, :directory_connector] Object type. Always `directory_connector`.
        end
      end
    end
  end
end
