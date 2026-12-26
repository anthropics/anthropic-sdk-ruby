# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaAPIKey < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaAPIKey,
                Anthropic::Internal::AnyHash
              )
            end

          # ID of the API key.
          sig { returns(String) }
          attr_accessor :id

          # RFC 3339 datetime string indicating when the API Key was created.
          sig { returns(Time) }
          attr_accessor :created_at

          # The ID and type of the actor that created the API key, or `null` when the
          # creator is not recorded (legacy, workload-identity-federated, or system-created
          # keys).
          sig do
            returns(
              T.nilable(Anthropic::Beta::Organization::BetaAPIKeyCreatedBy)
            )
          end
          attr_reader :created_by

          sig do
            params(
              created_by:
                T.nilable(
                  Anthropic::Beta::Organization::BetaAPIKeyCreatedBy::OrHash
                )
            ).void
          end
          attr_writer :created_by

          # RFC 3339 datetime string indicating when the API Key expires, or `null` if it
          # never expires.
          sig { returns(T.nilable(Time)) }
          attr_accessor :expires_at

          # Type of the API key.
          #
          # - `"user"` or `"service_account"`: acts as the user or service account in
          #   `principal`.
          # - `"legacy_workspace"`: has a Workspace and no `principal`.
          # - `"legacy_admin"`: an Admin API key, which has no Workspace and no `principal`.
          #
          # No type will ever need more data, because `principal` and `scope` hold it.
          sig do
            returns(Anthropic::Beta::Organization::BetaAPIKeyType::TaggedSymbol)
          end
          attr_accessor :key_type

          # Name of the API key.
          sig { returns(String) }
          attr_accessor :name

          # Partially redacted hint for the API key.
          sig { returns(T.nilable(String)) }
          attr_accessor :partial_key_hint

          # The principal the API key acts as (a User or a Service Account), or `null` if
          # the API key is not bound to a principal.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Organization::BetaAPIKey::Principal::Variants
              )
            )
          end
          attr_accessor :principal

          # Where the API key belongs: its Workspace
          # (`{"type": "workspace", "workspace_id": "wrkspc_..."}`, with the Workspace's
          # real ID even when it is the organization's default Workspace), or the
          # organization (`{"type": "organization"}`) for an Admin API key or a
          # principal-bound API key that has no Workspace.
          sig do
            returns(Anthropic::Beta::Organization::BetaAPIKey::Scope::Variants)
          end
          attr_accessor :scope

          # Status of the API key.
          sig do
            returns(
              Anthropic::Beta::Organization::BetaAPIKey::Status::TaggedSymbol
            )
          end
          attr_accessor :status

          # Object type.
          #
          # For API Keys, this is always `"api_key"`.
          sig { returns(Symbol) }
          attr_accessor :type

          sig do
            params(
              id: String,
              created_at: Time,
              created_by:
                T.nilable(
                  Anthropic::Beta::Organization::BetaAPIKeyCreatedBy::OrHash
                ),
              expires_at: T.nilable(Time),
              key_type: Anthropic::Beta::Organization::BetaAPIKeyType::OrSymbol,
              name: String,
              partial_key_hint: T.nilable(String),
              principal:
                T.nilable(
                  T.any(
                    Anthropic::Beta::Organization::BetaAPIKeyUserActor::OrHash,
                    Anthropic::Beta::Organization::BetaAPIKeyServiceAccountActor::OrHash
                  )
                ),
              scope:
                T.any(
                  Anthropic::Beta::Organization::BetaAPIKeyOrganizationScope::OrHash,
                  Anthropic::Beta::Organization::BetaAPIKeyWorkspaceScope::OrHash
                ),
              status:
                Anthropic::Beta::Organization::BetaAPIKey::Status::OrSymbol,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # ID of the API key.
            id:,
            # RFC 3339 datetime string indicating when the API Key was created.
            created_at:,
            # The ID and type of the actor that created the API key, or `null` when the
            # creator is not recorded (legacy, workload-identity-federated, or system-created
            # keys).
            created_by:,
            # RFC 3339 datetime string indicating when the API Key expires, or `null` if it
            # never expires.
            expires_at:,
            # Type of the API key.
            #
            # - `"user"` or `"service_account"`: acts as the user or service account in
            #   `principal`.
            # - `"legacy_workspace"`: has a Workspace and no `principal`.
            # - `"legacy_admin"`: an Admin API key, which has no Workspace and no `principal`.
            #
            # No type will ever need more data, because `principal` and `scope` hold it.
            key_type:,
            # Name of the API key.
            name:,
            # Partially redacted hint for the API key.
            partial_key_hint:,
            # The principal the API key acts as (a User or a Service Account), or `null` if
            # the API key is not bound to a principal.
            principal:,
            # Where the API key belongs: its Workspace
            # (`{"type": "workspace", "workspace_id": "wrkspc_..."}`, with the Workspace's
            # real ID even when it is the organization's default Workspace), or the
            # organization (`{"type": "organization"}`) for an Admin API key or a
            # principal-bound API key that has no Workspace.
            scope:,
            # Status of the API key.
            status:,
            # Object type.
            #
            # For API Keys, this is always `"api_key"`.
            type: :api_key
          )
          end

          sig do
            override.returns(
              {
                id: String,
                created_at: Time,
                created_by:
                  T.nilable(Anthropic::Beta::Organization::BetaAPIKeyCreatedBy),
                expires_at: T.nilable(Time),
                key_type:
                  Anthropic::Beta::Organization::BetaAPIKeyType::TaggedSymbol,
                name: String,
                partial_key_hint: T.nilable(String),
                principal:
                  T.nilable(
                    Anthropic::Beta::Organization::BetaAPIKey::Principal::Variants
                  ),
                scope:
                  Anthropic::Beta::Organization::BetaAPIKey::Scope::Variants,
                status:
                  Anthropic::Beta::Organization::BetaAPIKey::Status::TaggedSymbol,
                type: Symbol
              }
            )
          end
          def to_hash
          end

          # The principal the API key acts as (a User or a Service Account), or `null` if
          # the API key is not bound to a principal.
          module Principal
            extend Anthropic::Internal::Type::Union

            Variants =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::BetaAPIKeyUserActor,
                  Anthropic::Beta::Organization::BetaAPIKeyServiceAccountActor
                )
              end

            module Type
              extend Anthropic::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Anthropic::Beta::Organization::BetaAPIKey::Principal::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              USER_ACTOR =
                T.let(
                  :user_actor,
                  Anthropic::Beta::Organization::BetaAPIKey::Principal::Type::TaggedSymbol
                )
              SERVICE_ACCOUNT_ACTOR =
                T.let(
                  :service_account_actor,
                  Anthropic::Beta::Organization::BetaAPIKey::Principal::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Organization::BetaAPIKey::Principal::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Organization::BetaAPIKey::Principal::Variants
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
                  Anthropic::Beta::Organization::BetaAPIKey::Principal::Type::OrSymbol,
                user_id: String,
                service_account_id: String
              ).returns(
                Anthropic::Beta::Organization::BetaAPIKey::Principal::Variants
              )
            end
            def self.new(
              type:,
              # ID of the User the API key acts as.
              user_id: nil,
              # ID of the Service Account the API key acts as.
              service_account_id: nil
            )
            end
          end

          # Where the API key belongs: its Workspace
          # (`{"type": "workspace", "workspace_id": "wrkspc_..."}`, with the Workspace's
          # real ID even when it is the organization's default Workspace), or the
          # organization (`{"type": "organization"}`) for an Admin API key or a
          # principal-bound API key that has no Workspace.
          module Scope
            extend Anthropic::Internal::Type::Union

            Variants =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::BetaAPIKeyOrganizationScope,
                  Anthropic::Beta::Organization::BetaAPIKeyWorkspaceScope
                )
              end

            module Type
              extend Anthropic::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Anthropic::Beta::Organization::BetaAPIKey::Scope::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              ORGANIZATION =
                T.let(
                  :organization,
                  Anthropic::Beta::Organization::BetaAPIKey::Scope::Type::TaggedSymbol
                )
              WORKSPACE =
                T.let(
                  :workspace,
                  Anthropic::Beta::Organization::BetaAPIKey::Scope::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Organization::BetaAPIKey::Scope::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Organization::BetaAPIKey::Scope::Variants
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
                  Anthropic::Beta::Organization::BetaAPIKey::Scope::Type::OrSymbol,
                workspace_id: String
              ).returns(
                Anthropic::Beta::Organization::BetaAPIKey::Scope::Variants
              )
            end
            def self.new(
              type:,
              # ID of the Workspace the API key belongs to, including when it is the
              # organization's default Workspace.
              workspace_id: nil
            )
            end
          end

          # Status of the API key.
          module Status
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(Symbol, Anthropic::Beta::Organization::BetaAPIKey::Status)
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ACTIVE =
              T.let(
                :active,
                Anthropic::Beta::Organization::BetaAPIKey::Status::TaggedSymbol
              )
            ARCHIVED =
              T.let(
                :archived,
                Anthropic::Beta::Organization::BetaAPIKey::Status::TaggedSymbol
              )
            EXPIRED =
              T.let(
                :expired,
                Anthropic::Beta::Organization::BetaAPIKey::Status::TaggedSymbol
              )
            INACTIVE =
              T.let(
                :inactive,
                Anthropic::Beta::Organization::BetaAPIKey::Status::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Organization::BetaAPIKey::Status::TaggedSymbol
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
end
