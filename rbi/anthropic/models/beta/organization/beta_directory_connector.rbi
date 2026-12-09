# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaDirectoryConnector < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaDirectoryConnector,
                Anthropic::Internal::AnyHash
              )
            end

          # Tagged ID of the directory listing (`mcpd_` prefix). The same for every
          # organization; distinct from the `mcpsrv_` ID an organization's enabled connector
          # has.
          sig { returns(String) }
          attr_accessor :id

          # The listing's one-line description; null when the listing gives none, or once
          # delisted.
          sig { returns(T.nilable(String)) }
          attr_accessor :description

          # The listing's page in the connector directory on claude.ai; null when the
          # listing has no page yet, or once delisted.
          sig { returns(T.nilable(String)) }
          attr_accessor :directory_url

          # The listing's display name as members see it; when the directory no longer lists
          # the connector, the name it last gave it, or null.
          sig { returns(T.nilable(String)) }
          attr_accessor :name

          # Object type. Always `directory_connector`.
          sig { returns(Symbol) }
          attr_accessor :type

          # The origin (scheme://host[:port]) of the server's URL, never its path or query;
          # null when the listing has no fixed URL (none, or one chosen at enable time), or
          # once delisted.
          sig { returns(T.nilable(String)) }
          attr_accessor :url

          # A connector's listing in the connector directory, embedded to identify a
          # Connector Request, a Connector Request Block or the listing a Connector was
          # added from. Not a resource of this API.
          sig do
            params(
              id: String,
              description: T.nilable(String),
              directory_url: T.nilable(String),
              name: T.nilable(String),
              url: T.nilable(String),
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Tagged ID of the directory listing (`mcpd_` prefix). The same for every
            # organization; distinct from the `mcpsrv_` ID an organization's enabled connector
            # has.
            id:,
            # The listing's one-line description; null when the listing gives none, or once
            # delisted.
            description:,
            # The listing's page in the connector directory on claude.ai; null when the
            # listing has no page yet, or once delisted.
            directory_url:,
            # The listing's display name as members see it; when the directory no longer lists
            # the connector, the name it last gave it, or null.
            name:,
            # The origin (scheme://host[:port]) of the server's URL, never its path or query;
            # null when the listing has no fixed URL (none, or one chosen at enable time), or
            # once delisted.
            url:,
            # Object type. Always `directory_connector`.
            type: :directory_connector
          )
          end

          sig do
            override.returns(
              {
                id: String,
                description: T.nilable(String),
                directory_url: T.nilable(String),
                name: T.nilable(String),
                type: Symbol,
                url: T.nilable(String)
              }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
