# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # @see Anthropic::Resources::Beta::Organization::Connectors#retrieve
        class BetaConnector < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   Tagged ID of the connector (`mcpsrv_` prefix).
          #
          #   @return [String]
          required :id, String

          # @!attribute created_at
          #   RFC 3339 datetime string: when the organization added the connector.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute created_by
          #   Who added the connector: a `user_actor` for a member, an `api_actor` for an
          #   Admin API key, or a `system_actor` for an automated Anthropic process (see its
          #   `service`). null when this is not known: a connector at the URL of one of the
          #   default connectors Anthropic adds to organizations, added before 2026-07-01 UTC,
          #   when either Anthropic or a member may have added it; or, rarely, one added by an
          #   account that no longer exists. A `user_actor`'s `name` and `email_address` are
          #   null once the person has left the organization or deleted their account.
          #
          #   @return [Anthropic::Models::Beta::Organization::BetaConnectorUserActor, Anthropic::Models::Beta::Organization::BetaConnectorAPIActor, Anthropic::Models::Beta::Organization::BetaConnectorSystemActor, nil]
          required :created_by,
                   union: -> {
                     Anthropic::Beta::Organization::BetaConnector::CreatedBy
                   },
                   nil?: true

          # @!attribute directory_connector
          #   The directory listing the connector was added from; null for a custom connector.
          #
          #   @return [Anthropic::Models::Beta::Organization::BetaDirectoryConnector, nil]
          required :directory_connector,
                   -> {
                     Anthropic::Beta::Organization::BetaDirectoryConnector
                   },
                   nil?: true

          # @!attribute enabled
          #   The owner's on/off switch: false exactly when `tool_policies` has a `*` entry of
          #   `blocked`.
          #
          #   @return [Boolean]
          required :enabled, Anthropic::Internal::Type::Boolean

          # @!attribute installation_source
          #   `directory` when added from a directory listing, otherwise `custom`.
          #
          #   @return [Symbol, Anthropic::Models::Beta::Organization::BetaConnector::InstallationSource]
          required :installation_source,
                   enum: -> { Anthropic::Beta::Organization::BetaConnector::InstallationSource }

          # @!attribute managed_auth
          #   Whether managed sign-in through the organization's identity provider is on.
          #
          #   @return [Boolean]
          required :managed_auth, Anthropic::Internal::Type::Boolean

          # @!attribute name
          #   Display name; null when it cannot currently be read.
          #
          #   @return [String, nil]
          required :name, String, nil?: true

          # @!attribute tool_policies
          #   The most the owner lets members allow for each tool. A tool without an entry is
          #   unrestricted; `*` comes first, then entries by `tool_name`, each name once.
          #
          #   @return [Array<Anthropic::Models::Beta::Organization::BetaConnectorToolPolicy>]
          required :tool_policies,
                   -> { Anthropic::Internal::Type::ArrayOf[Anthropic::Beta::Organization::BetaConnectorToolPolicy] }

          # @!attribute type
          #   Object type. Always `connector`.
          #
          #   @return [Symbol, :connector]
          required :type, const: :connector

          # @!attribute updated_at
          #   RFC 3339 datetime string: when the connector's name, URL or other settings last
          #   changed. Setting a tool restriction alone does not change it.
          #
          #   @return [Time]
          required :updated_at, Time

          # @!attribute updated_by
          #   Who last changed the connector's own settings; null until someone has, or when
          #   the last change was Anthropic's. A `user_actor`'s `name` and `email_address`
          #   follow the same rule as on `created_by`.
          #
          #   @return [Anthropic::Models::Beta::Organization::BetaConnectorUserActor, Anthropic::Models::Beta::Organization::BetaConnectorAPIActor, nil]
          required :updated_by,
                   union: -> {
                     Anthropic::Beta::Organization::BetaConnector::UpdatedBy
                   },
                   nil?: true

          # @!attribute url
          #   The origin (scheme://host[:port]) of the connector's URL, never its path or
          #   query; null when the stored URL has no publishable origin.
          #
          #   @return [String, nil]
          required :url, String, nil?: true

          # @!method initialize(id:, created_at:, created_by:, directory_connector:, enabled:, installation_source:, managed_auth:, name:, tool_policies:, updated_at:, updated_by:, url:, type: :connector)
          #   A remote MCP server the organization has added. `enabled` is false exactly when
          #   `tool_policies` has a `*` entry of `blocked`, and `installation_source` is
          #   `directory` exactly when `directory_connector` is set.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::BetaConnector} for more details.
          #
          #   @param id [String] Tagged ID of the connector (`mcpsrv_` prefix).
          #
          #   @param created_at [Time] RFC 3339 datetime string: when the organization added the connector.
          #
          #   @param created_by [Anthropic::Models::Beta::Organization::BetaConnectorUserActor, Anthropic::Models::Beta::Organization::BetaConnectorAPIActor, Anthropic::Models::Beta::Organization::BetaConnectorSystemActor, nil] Who added the connector: a `user_actor` for a member, an `api_actor` for an Admi
          #
          #   @param directory_connector [Anthropic::Models::Beta::Organization::BetaDirectoryConnector, nil] The directory listing the connector was added from; null for a custom connector.
          #
          #   @param enabled [Boolean] The owner's on/off switch: false exactly when `tool_policies` has a `*` entry of
          #
          #   @param installation_source [Symbol, Anthropic::Models::Beta::Organization::BetaConnector::InstallationSource] `directory` when added from a directory listing, otherwise `custom`.
          #
          #   @param managed_auth [Boolean] Whether managed sign-in through the organization's identity provider is on.
          #
          #   @param name [String, nil] Display name; null when it cannot currently be read.
          #
          #   @param tool_policies [Array<Anthropic::Models::Beta::Organization::BetaConnectorToolPolicy>] The most the owner lets members allow for each tool. A tool without an entry is
          #
          #   @param updated_at [Time] RFC 3339 datetime string: when the connector's name, URL or other settings last
          #
          #   @param updated_by [Anthropic::Models::Beta::Organization::BetaConnectorUserActor, Anthropic::Models::Beta::Organization::BetaConnectorAPIActor, nil] Who last changed the connector's own settings; null until someone has, or when t
          #
          #   @param url [String, nil] The origin (scheme://host[:port]) of the connector's URL, never its path or quer
          #
          #   @param type [Symbol, :connector] Object type. Always `connector`.

          # Who added the connector: a `user_actor` for a member, an `api_actor` for an
          # Admin API key, or a `system_actor` for an automated Anthropic process (see its
          # `service`). null when this is not known: a connector at the URL of one of the
          # default connectors Anthropic adds to organizations, added before 2026-07-01 UTC,
          # when either Anthropic or a member may have added it; or, rarely, one added by an
          # account that no longer exists. A `user_actor`'s `name` and `email_address` are
          # null once the person has left the organization or deleted their account.
          #
          # @see Anthropic::Models::Beta::Organization::BetaConnector#created_by
          module CreatedBy
            extend Anthropic::Internal::Type::Union

            discriminator :type

            # A member of the organization, by identity only: their user ID, name and
            # email address.
            variant :user_actor, -> { Anthropic::Beta::Organization::BetaConnectorUserActor }

            # The Admin API key that acted, identified by its ID.
            variant :api_actor, -> { Anthropic::Beta::Organization::BetaConnectorAPIActor }

            # An automated Anthropic process, acting without a member or an API key.
            variant :system_actor, -> { Anthropic::Beta::Organization::BetaConnectorSystemActor }

            module Type
              extend Anthropic::Internal::Type::Enum

              USER_ACTOR = :user_actor
              API_ACTOR = :api_actor
              SYSTEM_ACTOR = :system_actor

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @!method self.variants
            #   @return [Array(Anthropic::Models::Beta::Organization::BetaConnectorUserActor, Anthropic::Models::Beta::Organization::BetaConnectorAPIActor, Anthropic::Models::Beta::Organization::BetaConnectorSystemActor)]

            # Creates a new instance of the variant class whose `type` matches the given
            # value, passing the remaining arguments to its constructor.
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Organization::BetaConnector::CreatedBy} for more
            # details.
            #
            # @param type [Symbol, Anthropic::Models::Beta::Organization::BetaConnector::CreatedBy::Type, String]
            #
            # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
            #
            #   @option args [String, nil] :email_address The member's email address; null if the account was deleted.
            #
            #   @option args [String, nil] :name The member's full name; null if not set or the account was deleted.
            #
            #   @option args [String] :user_id Tagged ID of the user (`user_` prefix).
            #
            #   @option args [String] :api_key_id Tagged ID of the API key (`apikey_` prefix).
            #
            #   @option args [String, nil] :service Which Anthropic process acted: `default-connectors`, which adds an organization'
            #
            # @raise [ArgumentError]
            # @return [Anthropic::Models::Beta::Organization::BetaConnectorUserActor, Anthropic::Models::Beta::Organization::BetaConnectorAPIActor, Anthropic::Models::Beta::Organization::BetaConnectorSystemActor]
            def self.new(type:, **args)
              case type.to_sym
              when :user_actor
                Anthropic::Beta::Organization::BetaConnectorUserActor.new(**args)
              when :api_actor
                Anthropic::Beta::Organization::BetaConnectorAPIActor.new(**args)
              when :system_actor
                Anthropic::Beta::Organization::BetaConnectorSystemActor.new(**args)
              else
                raise ArgumentError, "unknown type: #{type}"
              end
            end
          end

          # `directory` when added from a directory listing, otherwise `custom`.
          #
          # @see Anthropic::Models::Beta::Organization::BetaConnector#installation_source
          module InstallationSource
            extend Anthropic::Internal::Type::Enum

            CUSTOM = :custom
            DIRECTORY = :directory

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Who last changed the connector's own settings; null until someone has, or when
          # the last change was Anthropic's. A `user_actor`'s `name` and `email_address`
          # follow the same rule as on `created_by`.
          #
          # @see Anthropic::Models::Beta::Organization::BetaConnector#updated_by
          module UpdatedBy
            extend Anthropic::Internal::Type::Union

            discriminator :type

            # A member of the organization, by identity only: their user ID, name and
            # email address.
            variant :user_actor, -> { Anthropic::Beta::Organization::BetaConnectorUserActor }

            # The Admin API key that acted, identified by its ID.
            variant :api_actor, -> { Anthropic::Beta::Organization::BetaConnectorAPIActor }

            module Type
              extend Anthropic::Internal::Type::Enum

              USER_ACTOR = :user_actor
              API_ACTOR = :api_actor

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @!method self.variants
            #   @return [Array(Anthropic::Models::Beta::Organization::BetaConnectorUserActor, Anthropic::Models::Beta::Organization::BetaConnectorAPIActor)]

            # Creates a new instance of the variant class whose `type` matches the given
            # value, passing the remaining arguments to its constructor.
            #
            # @param type [Symbol, Anthropic::Models::Beta::Organization::BetaConnector::UpdatedBy::Type, String]
            #
            # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
            #
            #   @option args [String, nil] :email_address The member's email address; null if the account was deleted.
            #
            #   @option args [String, nil] :name The member's full name; null if not set or the account was deleted.
            #
            #   @option args [String] :user_id Tagged ID of the user (`user_` prefix).
            #
            #   @option args [String] :api_key_id Tagged ID of the API key (`apikey_` prefix).
            #
            # @raise [ArgumentError]
            # @return [Anthropic::Models::Beta::Organization::BetaConnectorUserActor, Anthropic::Models::Beta::Organization::BetaConnectorAPIActor]
            def self.new(type:, **args)
              case type.to_sym
              when :user_actor
                Anthropic::Beta::Organization::BetaConnectorUserActor.new(**args)
              when :api_actor
                Anthropic::Beta::Organization::BetaConnectorAPIActor.new(**args)
              else
                raise ArgumentError, "unknown type: #{type}"
              end
            end
          end
        end
      end
    end
  end
end
