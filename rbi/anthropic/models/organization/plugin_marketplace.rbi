# typed: strong

module Anthropic
  module Models
    module Organization
      class PluginMarketplace < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Organization::PluginMarketplace,
              Anthropic::Internal::AnyHash
            )
          end

        # The plugin marketplace's ID, prefixed `marketplace_`.
        sig { returns(String) }
        attr_accessor :id

        # RFC 3339.
        sig { returns(Time) }
        attr_accessor :created_at

        # Organization plugin marketplace: the organization-wide setting every Plugin in
        # it with no setting of its own gets. Null for a member's personal plugin
        # marketplace. One of `required`, `auto_install`, `available`, `not_available`; a
        # value this API does not yet name is returned as stored.
        sig do
          returns(
            T.nilable(
              Anthropic::Organization::PluginInstallationPreference::TaggedSymbol
            )
          )
        end
        attr_accessor :default_installation_preference

        # RFC 3339. When the most recent synchronization attempt to finish did so,
        # whatever its outcome; for a repository plugin marketplace no synchronization has
        # run on yet, when it was created. Null for a plugin marketplace that is not
        # synchronized from a repository.
        sig { returns(T.nilable(Time)) }
        attr_accessor :last_sync_ended_at

        # The commit the last synchronization attempt that reached the repository read,
        # whether or not its content was then accepted (see `sync_status`); an attempt
        # that ends `failed_auth` or `failed_transient` leaves it unchanged. Null until an
        # attempt has first read the repository, and for a plugin marketplace that is not
        # synchronized from a repository.
        sig { returns(T.nilable(String)) }
        attr_accessor :last_sync_read_sha

        # Fixed for the plugin marketplace's lifetime.
        sig { returns(String) }
        attr_accessor :name

        # The organization, or the member whose personal plugin marketplace it is.
        sig { returns(Anthropic::Organization::PluginOwner::Variants) }
        attr_accessor :owner

        # Where the plugin marketplace's Plugins come from: `manual` when they are
        # uploaded; `github`, `gitlab` or `public_git` when they are synchronized from the
        # Git repository the owner connected, into which nothing can be uploaded;
        # `directory` is Anthropic's own catalog, which this API does not list. A value
        # this API does not yet name is returned as stored.
        sig do
          returns(
            Anthropic::Organization::PluginMarketplaceSource::TaggedSymbol
          )
        end
        attr_accessor :source

        # Outcome of the plugin marketplace's most recent synchronization: one of
        # `success`, `in_progress`, `failed_content`, `failed_transient`, `failed_auth`,
        # `failed_limits`; a value this API does not yet name is returned as stored. Null
        # until a synchronization is first attempted — so always for a `manual` plugin
        # marketplace.
        sig do
          returns(
            T.nilable(
              Anthropic::Organization::PluginMarketplace::SyncStatus::TaggedSymbol
            )
          )
        end
        attr_accessor :sync_status

        # Always `plugin_marketplace`.
        sig { returns(Symbol) }
        attr_accessor :type

        sig do
          params(
            id: String,
            created_at: Time,
            default_installation_preference:
              T.nilable(
                Anthropic::Organization::PluginInstallationPreference::OrSymbol
              ),
            last_sync_ended_at: T.nilable(Time),
            last_sync_read_sha: T.nilable(String),
            name: String,
            owner:
              T.any(
                Anthropic::Organization::PluginOwnerOrganization::OrHash,
                Anthropic::Organization::PluginOwnerUser::OrHash
              ),
            source: Anthropic::Organization::PluginMarketplaceSource::OrSymbol,
            sync_status:
              T.nilable(
                Anthropic::Organization::PluginMarketplace::SyncStatus::OrSymbol
              ),
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # The plugin marketplace's ID, prefixed `marketplace_`.
          id:,
          # RFC 3339.
          created_at:,
          # Organization plugin marketplace: the organization-wide setting every Plugin in
          # it with no setting of its own gets. Null for a member's personal plugin
          # marketplace. One of `required`, `auto_install`, `available`, `not_available`; a
          # value this API does not yet name is returned as stored.
          default_installation_preference:,
          # RFC 3339. When the most recent synchronization attempt to finish did so,
          # whatever its outcome; for a repository plugin marketplace no synchronization has
          # run on yet, when it was created. Null for a plugin marketplace that is not
          # synchronized from a repository.
          last_sync_ended_at:,
          # The commit the last synchronization attempt that reached the repository read,
          # whether or not its content was then accepted (see `sync_status`); an attempt
          # that ends `failed_auth` or `failed_transient` leaves it unchanged. Null until an
          # attempt has first read the repository, and for a plugin marketplace that is not
          # synchronized from a repository.
          last_sync_read_sha:,
          # Fixed for the plugin marketplace's lifetime.
          name:,
          # The organization, or the member whose personal plugin marketplace it is.
          owner:,
          # Where the plugin marketplace's Plugins come from: `manual` when they are
          # uploaded; `github`, `gitlab` or `public_git` when they are synchronized from the
          # Git repository the owner connected, into which nothing can be uploaded;
          # `directory` is Anthropic's own catalog, which this API does not list. A value
          # this API does not yet name is returned as stored.
          source:,
          # Outcome of the plugin marketplace's most recent synchronization: one of
          # `success`, `in_progress`, `failed_content`, `failed_transient`, `failed_auth`,
          # `failed_limits`; a value this API does not yet name is returned as stored. Null
          # until a synchronization is first attempted — so always for a `manual` plugin
          # marketplace.
          sync_status:,
          # Always `plugin_marketplace`.
          type: :plugin_marketplace
        )
        end

        sig do
          override.returns(
            {
              id: String,
              created_at: Time,
              default_installation_preference:
                T.nilable(
                  Anthropic::Organization::PluginInstallationPreference::TaggedSymbol
                ),
              last_sync_ended_at: T.nilable(Time),
              last_sync_read_sha: T.nilable(String),
              name: String,
              owner: Anthropic::Organization::PluginOwner::Variants,
              source:
                Anthropic::Organization::PluginMarketplaceSource::TaggedSymbol,
              sync_status:
                T.nilable(
                  Anthropic::Organization::PluginMarketplace::SyncStatus::TaggedSymbol
                ),
              type: Symbol
            }
          )
        end
        def to_hash
        end

        # Outcome of the plugin marketplace's most recent synchronization: one of
        # `success`, `in_progress`, `failed_content`, `failed_transient`, `failed_auth`,
        # `failed_limits`; a value this API does not yet name is returned as stored. Null
        # until a synchronization is first attempted — so always for a `manual` plugin
        # marketplace.
        module SyncStatus
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Anthropic::Organization::PluginMarketplace::SyncStatus
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          FAILED_AUTH =
            T.let(
              :failed_auth,
              Anthropic::Organization::PluginMarketplace::SyncStatus::TaggedSymbol
            )
          FAILED_CONTENT =
            T.let(
              :failed_content,
              Anthropic::Organization::PluginMarketplace::SyncStatus::TaggedSymbol
            )
          FAILED_LIMITS =
            T.let(
              :failed_limits,
              Anthropic::Organization::PluginMarketplace::SyncStatus::TaggedSymbol
            )
          FAILED_TRANSIENT =
            T.let(
              :failed_transient,
              Anthropic::Organization::PluginMarketplace::SyncStatus::TaggedSymbol
            )
          IN_PROGRESS =
            T.let(
              :in_progress,
              Anthropic::Organization::PluginMarketplace::SyncStatus::TaggedSymbol
            )
          SUCCESS =
            T.let(
              :success,
              Anthropic::Organization::PluginMarketplace::SyncStatus::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Organization::PluginMarketplace::SyncStatus::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
