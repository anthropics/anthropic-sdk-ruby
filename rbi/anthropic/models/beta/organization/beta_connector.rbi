# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaConnector < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaConnector,
                Anthropic::Internal::AnyHash
              )
            end

          # Tagged ID of the connector (`mcpsrv_` prefix).
          sig { returns(String) }
          attr_accessor :id

          # RFC 3339 datetime string: when the organization added the connector.
          sig { returns(Time) }
          attr_accessor :created_at

          # Who added the connector: a `user_actor` for a member, an `api_actor` for an
          # Admin API key, or a `system_actor` for an automated Anthropic process (see its
          # `service`). null when this is not known: a connector at the URL of one of the
          # default connectors Anthropic adds to organizations, added before 2026-07-01 UTC,
          # when either Anthropic or a member may have added it; or, rarely, one added by an
          # account that no longer exists. A `user_actor`'s `name` and `email_address` are
          # null once the person has left the organization or deleted their account.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Organization::BetaConnector::CreatedBy::Variants
              )
            )
          end
          attr_accessor :created_by

          # The directory listing the connector was added from; null for a custom connector.
          sig do
            returns(
              T.nilable(Anthropic::Beta::Organization::BetaDirectoryConnector)
            )
          end
          attr_reader :directory_connector

          sig do
            params(
              directory_connector:
                T.nilable(
                  Anthropic::Beta::Organization::BetaDirectoryConnector::OrHash
                )
            ).void
          end
          attr_writer :directory_connector

          # The owner's on/off switch: false exactly when `tool_policies` has a `*` entry of
          # `blocked`.
          sig { returns(T::Boolean) }
          attr_accessor :enabled

          # `directory` when added from a directory listing, otherwise `custom`.
          sig do
            returns(
              Anthropic::Beta::Organization::BetaConnector::InstallationSource::TaggedSymbol
            )
          end
          attr_accessor :installation_source

          # Whether managed sign-in through the organization's identity provider is on.
          sig { returns(T::Boolean) }
          attr_accessor :managed_auth

          # Display name; null when it cannot currently be read.
          sig { returns(T.nilable(String)) }
          attr_accessor :name

          # The most the owner lets members allow for each tool. A tool without an entry is
          # unrestricted; `*` comes first, then entries by `tool_name`, each name once.
          sig do
            returns(
              T::Array[Anthropic::Beta::Organization::BetaConnectorToolPolicy]
            )
          end
          attr_accessor :tool_policies

          # Object type. Always `connector`.
          sig { returns(Symbol) }
          attr_accessor :type

          # RFC 3339 datetime string: when the connector's name, URL or other settings last
          # changed. Setting a tool restriction alone does not change it.
          sig { returns(Time) }
          attr_accessor :updated_at

          # Who last changed the connector's own settings; null until someone has, or when
          # the last change was Anthropic's. A `user_actor`'s `name` and `email_address`
          # follow the same rule as on `created_by`.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Organization::BetaConnector::UpdatedBy::Variants
              )
            )
          end
          attr_accessor :updated_by

          # The origin (scheme://host[:port]) of the connector's URL, never its path or
          # query; null when the stored URL has no publishable origin.
          sig { returns(T.nilable(String)) }
          attr_accessor :url

          # A remote MCP server the organization has added. `enabled` is false exactly when
          # `tool_policies` has a `*` entry of `blocked`, and `installation_source` is
          # `directory` exactly when `directory_connector` is set.
          sig do
            params(
              id: String,
              created_at: Time,
              created_by:
                T.nilable(
                  T.any(
                    Anthropic::Beta::Organization::BetaConnectorUserActor::OrHash,
                    Anthropic::Beta::Organization::BetaConnectorAPIActor::OrHash,
                    Anthropic::Beta::Organization::BetaConnectorSystemActor::OrHash
                  )
                ),
              directory_connector:
                T.nilable(
                  Anthropic::Beta::Organization::BetaDirectoryConnector::OrHash
                ),
              enabled: T::Boolean,
              installation_source:
                Anthropic::Beta::Organization::BetaConnector::InstallationSource::OrSymbol,
              managed_auth: T::Boolean,
              name: T.nilable(String),
              tool_policies:
                T::Array[
                  Anthropic::Beta::Organization::BetaConnectorToolPolicy::OrHash
                ],
              updated_at: Time,
              updated_by:
                T.nilable(
                  T.any(
                    Anthropic::Beta::Organization::BetaConnectorUserActor::OrHash,
                    Anthropic::Beta::Organization::BetaConnectorAPIActor::OrHash
                  )
                ),
              url: T.nilable(String),
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Tagged ID of the connector (`mcpsrv_` prefix).
            id:,
            # RFC 3339 datetime string: when the organization added the connector.
            created_at:,
            # Who added the connector: a `user_actor` for a member, an `api_actor` for an
            # Admin API key, or a `system_actor` for an automated Anthropic process (see its
            # `service`). null when this is not known: a connector at the URL of one of the
            # default connectors Anthropic adds to organizations, added before 2026-07-01 UTC,
            # when either Anthropic or a member may have added it; or, rarely, one added by an
            # account that no longer exists. A `user_actor`'s `name` and `email_address` are
            # null once the person has left the organization or deleted their account.
            created_by:,
            # The directory listing the connector was added from; null for a custom connector.
            directory_connector:,
            # The owner's on/off switch: false exactly when `tool_policies` has a `*` entry of
            # `blocked`.
            enabled:,
            # `directory` when added from a directory listing, otherwise `custom`.
            installation_source:,
            # Whether managed sign-in through the organization's identity provider is on.
            managed_auth:,
            # Display name; null when it cannot currently be read.
            name:,
            # The most the owner lets members allow for each tool. A tool without an entry is
            # unrestricted; `*` comes first, then entries by `tool_name`, each name once.
            tool_policies:,
            # RFC 3339 datetime string: when the connector's name, URL or other settings last
            # changed. Setting a tool restriction alone does not change it.
            updated_at:,
            # Who last changed the connector's own settings; null until someone has, or when
            # the last change was Anthropic's. A `user_actor`'s `name` and `email_address`
            # follow the same rule as on `created_by`.
            updated_by:,
            # The origin (scheme://host[:port]) of the connector's URL, never its path or
            # query; null when the stored URL has no publishable origin.
            url:,
            # Object type. Always `connector`.
            type: :connector
          )
          end

          sig do
            override.returns(
              {
                id: String,
                created_at: Time,
                created_by:
                  T.nilable(
                    Anthropic::Beta::Organization::BetaConnector::CreatedBy::Variants
                  ),
                directory_connector:
                  T.nilable(
                    Anthropic::Beta::Organization::BetaDirectoryConnector
                  ),
                enabled: T::Boolean,
                installation_source:
                  Anthropic::Beta::Organization::BetaConnector::InstallationSource::TaggedSymbol,
                managed_auth: T::Boolean,
                name: T.nilable(String),
                tool_policies:
                  T::Array[
                    Anthropic::Beta::Organization::BetaConnectorToolPolicy
                  ],
                type: Symbol,
                updated_at: Time,
                updated_by:
                  T.nilable(
                    Anthropic::Beta::Organization::BetaConnector::UpdatedBy::Variants
                  ),
                url: T.nilable(String)
              }
            )
          end
          def to_hash
          end

          # Who added the connector: a `user_actor` for a member, an `api_actor` for an
          # Admin API key, or a `system_actor` for an automated Anthropic process (see its
          # `service`). null when this is not known: a connector at the URL of one of the
          # default connectors Anthropic adds to organizations, added before 2026-07-01 UTC,
          # when either Anthropic or a member may have added it; or, rarely, one added by an
          # account that no longer exists. A `user_actor`'s `name` and `email_address` are
          # null once the person has left the organization or deleted their account.
          module CreatedBy
            extend Anthropic::Internal::Type::Union

            Variants =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::BetaConnectorUserActor,
                  Anthropic::Beta::Organization::BetaConnectorAPIActor,
                  Anthropic::Beta::Organization::BetaConnectorSystemActor
                )
              end

            module Type
              extend Anthropic::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Anthropic::Beta::Organization::BetaConnector::CreatedBy::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              USER_ACTOR =
                T.let(
                  :user_actor,
                  Anthropic::Beta::Organization::BetaConnector::CreatedBy::Type::TaggedSymbol
                )
              API_ACTOR =
                T.let(
                  :api_actor,
                  Anthropic::Beta::Organization::BetaConnector::CreatedBy::Type::TaggedSymbol
                )
              SYSTEM_ACTOR =
                T.let(
                  :system_actor,
                  Anthropic::Beta::Organization::BetaConnector::CreatedBy::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Organization::BetaConnector::CreatedBy::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Organization::BetaConnector::CreatedBy::Variants
                ]
              )
            end
            def self.variants
            end

            # Creates a new instance of the variant class whose `type` matches the given
            # value, passing the remaining arguments to its constructor.
            sig do
              params(
                type:
                  Anthropic::Beta::Organization::BetaConnector::CreatedBy::Type::OrSymbol,
                email_address: T.nilable(String),
                name: T.nilable(String),
                user_id: String,
                api_key_id: String,
                service: T.nilable(String)
              ).returns(
                Anthropic::Beta::Organization::BetaConnector::CreatedBy::Variants
              )
            end
            def self.new(
              type:,
              # The member's email address; null if the account was deleted.
              email_address: nil,
              # The member's full name; null if not set or the account was deleted.
              name: nil,
              # Tagged ID of the user (`user_` prefix).
              user_id: nil,
              # Tagged ID of the API key (`apikey_` prefix).
              api_key_id: nil,
              # Which Anthropic process acted: `default-connectors`, which adds an
              # organization's default connectors, or `connector-migration`, which turned the
              # organization's earlier Google integrations (Gmail, Google Calendar, Google
              # Drive) into connectors. Always set on a Connector.
              service: nil
            )
            end
          end

          # `directory` when added from a directory listing, otherwise `custom`.
          module InstallationSource
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Organization::BetaConnector::InstallationSource
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            CUSTOM =
              T.let(
                :custom,
                Anthropic::Beta::Organization::BetaConnector::InstallationSource::TaggedSymbol
              )
            DIRECTORY =
              T.let(
                :directory,
                Anthropic::Beta::Organization::BetaConnector::InstallationSource::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Organization::BetaConnector::InstallationSource::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # Who last changed the connector's own settings; null until someone has, or when
          # the last change was Anthropic's. A `user_actor`'s `name` and `email_address`
          # follow the same rule as on `created_by`.
          module UpdatedBy
            extend Anthropic::Internal::Type::Union

            Variants =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::BetaConnectorUserActor,
                  Anthropic::Beta::Organization::BetaConnectorAPIActor
                )
              end

            module Type
              extend Anthropic::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Anthropic::Beta::Organization::BetaConnector::UpdatedBy::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              USER_ACTOR =
                T.let(
                  :user_actor,
                  Anthropic::Beta::Organization::BetaConnector::UpdatedBy::Type::TaggedSymbol
                )
              API_ACTOR =
                T.let(
                  :api_actor,
                  Anthropic::Beta::Organization::BetaConnector::UpdatedBy::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Organization::BetaConnector::UpdatedBy::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Organization::BetaConnector::UpdatedBy::Variants
                ]
              )
            end
            def self.variants
            end

            # Creates a new instance of the variant class whose `type` matches the given
            # value, passing the remaining arguments to its constructor.
            sig do
              params(
                type:
                  Anthropic::Beta::Organization::BetaConnector::UpdatedBy::Type::OrSymbol,
                email_address: T.nilable(String),
                name: T.nilable(String),
                user_id: String,
                api_key_id: String
              ).returns(
                Anthropic::Beta::Organization::BetaConnector::UpdatedBy::Variants
              )
            end
            def self.new(
              type:,
              # The member's email address; null if the account was deleted.
              email_address: nil,
              # The member's full name; null if not set or the account was deleted.
              name: nil,
              # Tagged ID of the user (`user_` prefix).
              user_id: nil,
              # Tagged ID of the API key (`apikey_` prefix).
              api_key_id: nil
            )
            end
          end
        end
      end
    end
  end
end
