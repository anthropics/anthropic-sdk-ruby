# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Connectors
          class BetaConnectorRBACRole < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole,
                  Anthropic::Internal::AnyHash
                )
              end

            # Tagged ID of the connector (`mcpsrv_` prefix).
            sig { returns(String) }
            attr_accessor :connector_id

            # null when `permission` is `blocked` or `unknown`; otherwise `connector` when a
            # tool-access grant of the role is on this connector or one of its tools, and
            # `all_connectors` when only the role's grant on all connectors grants it. It says
            # where a grant exists, not which grant set the level.
            sig do
              returns(
                T.nilable(
                  Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole::GrantedVia::TaggedSymbol
                )
              )
            end
            attr_accessor :granted_via

            # `allow` (members need not approve each tool call), `ask` (members approve tool
            # calls), `blocked` (the role does not grant the connector), `custom` (the role
            # grants some of the connector's tools individually) or `unknown` (this endpoint
            # did not read the role's grants, because the role holds more permissions than
            # this endpoint reads or was no longer found when its grants were read; list them
            # with the List RBAC Role Permissions endpoint).
            sig do
              returns(
                Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole::Permission::TaggedSymbol
              )
            end
            attr_accessor :permission

            # Tagged ID of the RBAC Role (`rbac_role_` prefix), as the RBAC Roles endpoints
            # list it.
            sig { returns(String) }
            attr_accessor :rbac_role_id

            # Object type. Always `connector_rbac_role`.
            sig { returns(Symbol) }
            attr_accessor :type

            # One of the organization's RBAC Roles paired with what it grants for the
            # connector. RBAC Roles limit only members whose organization role is `managed`,
            # who can use the connector when any RBAC Role they hold grants it, and the
            # connector's `enabled` switch and `tool_policies` still apply.
            sig do
              params(
                connector_id: String,
                granted_via:
                  T.nilable(
                    Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole::GrantedVia::OrSymbol
                  ),
                permission:
                  Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole::Permission::OrSymbol,
                rbac_role_id: String,
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Tagged ID of the connector (`mcpsrv_` prefix).
              connector_id:,
              # null when `permission` is `blocked` or `unknown`; otherwise `connector` when a
              # tool-access grant of the role is on this connector or one of its tools, and
              # `all_connectors` when only the role's grant on all connectors grants it. It says
              # where a grant exists, not which grant set the level.
              granted_via:,
              # `allow` (members need not approve each tool call), `ask` (members approve tool
              # calls), `blocked` (the role does not grant the connector), `custom` (the role
              # grants some of the connector's tools individually) or `unknown` (this endpoint
              # did not read the role's grants, because the role holds more permissions than
              # this endpoint reads or was no longer found when its grants were read; list them
              # with the List RBAC Role Permissions endpoint).
              permission:,
              # Tagged ID of the RBAC Role (`rbac_role_` prefix), as the RBAC Roles endpoints
              # list it.
              rbac_role_id:,
              # Object type. Always `connector_rbac_role`.
              type: :connector_rbac_role
            )
            end

            sig do
              override.returns(
                {
                  connector_id: String,
                  granted_via:
                    T.nilable(
                      Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole::GrantedVia::TaggedSymbol
                    ),
                  permission:
                    Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole::Permission::TaggedSymbol,
                  rbac_role_id: String,
                  type: Symbol
                }
              )
            end
            def to_hash
            end

            # null when `permission` is `blocked` or `unknown`; otherwise `connector` when a
            # tool-access grant of the role is on this connector or one of its tools, and
            # `all_connectors` when only the role's grant on all connectors grants it. It says
            # where a grant exists, not which grant set the level.
            module GrantedVia
              extend Anthropic::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole::GrantedVia
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              ALL_CONNECTORS =
                T.let(
                  :all_connectors,
                  Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole::GrantedVia::TaggedSymbol
                )
              CONNECTOR =
                T.let(
                  :connector,
                  Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole::GrantedVia::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole::GrantedVia::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            # `allow` (members need not approve each tool call), `ask` (members approve tool
            # calls), `blocked` (the role does not grant the connector), `custom` (the role
            # grants some of the connector's tools individually) or `unknown` (this endpoint
            # did not read the role's grants, because the role holds more permissions than
            # this endpoint reads or was no longer found when its grants were read; list them
            # with the List RBAC Role Permissions endpoint).
            module Permission
              extend Anthropic::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole::Permission
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              ALLOW =
                T.let(
                  :allow,
                  Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole::Permission::TaggedSymbol
                )
              ASK =
                T.let(
                  :ask,
                  Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole::Permission::TaggedSymbol
                )
              BLOCKED =
                T.let(
                  :blocked,
                  Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole::Permission::TaggedSymbol
                )
              CUSTOM =
                T.let(
                  :custom,
                  Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole::Permission::TaggedSymbol
                )
              UNKNOWN =
                T.let(
                  :unknown,
                  Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole::Permission::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole::Permission::TaggedSymbol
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
end
