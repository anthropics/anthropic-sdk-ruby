# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Connectors
          # @see Anthropic::Resources::Beta::Organization::Connectors::RBACRoles#list
          class BetaConnectorRBACRole < Anthropic::Internal::Type::BaseModel
            # @!attribute connector_id
            #   Tagged ID of the connector (`mcpsrv_` prefix).
            #
            #   @return [String]
            required :connector_id, String

            # @!attribute granted_via
            #   null when `permission` is `blocked` or `unknown`; otherwise `connector` when a
            #   tool-access grant of the role is on this connector or one of its tools, and
            #   `all_connectors` when only the role's grant on all connectors grants it. It says
            #   where a grant exists, not which grant set the level.
            #
            #   @return [Symbol, Anthropic::Models::Beta::Organization::Connectors::BetaConnectorRBACRole::GrantedVia, nil]
            required :granted_via,
                     enum: -> {
                       Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole::GrantedVia
                     },
                     nil?: true

            # @!attribute permission
            #   `allow` (members need not approve each tool call), `ask` (members approve tool
            #   calls), `blocked` (the role does not grant the connector), `custom` (the role
            #   grants some of the connector's tools individually) or `unknown` (this endpoint
            #   did not read the role's grants, because the role holds more permissions than
            #   this endpoint reads or was no longer found when its grants were read; list them
            #   with the List RBAC Role Permissions endpoint).
            #
            #   @return [Symbol, Anthropic::Models::Beta::Organization::Connectors::BetaConnectorRBACRole::Permission]
            required :permission,
                     enum: -> { Anthropic::Beta::Organization::Connectors::BetaConnectorRBACRole::Permission }

            # @!attribute rbac_role_id
            #   Tagged ID of the RBAC Role (`rbac_role_` prefix), as the RBAC Roles endpoints
            #   list it.
            #
            #   @return [String]
            required :rbac_role_id, String

            # @!attribute type
            #   Object type. Always `connector_rbac_role`.
            #
            #   @return [Symbol, :connector_rbac_role]
            required :type, const: :connector_rbac_role

            # @!method initialize(connector_id:, granted_via:, permission:, rbac_role_id:, type: :connector_rbac_role)
            #   One of the organization's RBAC Roles paired with what it grants for the
            #   connector. RBAC Roles limit only members whose organization role is `managed`,
            #   who can use the connector when any RBAC Role they hold grants it, and the
            #   connector's `enabled` switch and `tool_policies` still apply.
            #
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Organization::Connectors::BetaConnectorRBACRole} for
            #   more details.
            #
            #   @param connector_id [String] Tagged ID of the connector (`mcpsrv_` prefix).
            #
            #   @param granted_via [Symbol, Anthropic::Models::Beta::Organization::Connectors::BetaConnectorRBACRole::GrantedVia, nil] null when `permission` is `blocked` or `unknown`; otherwise `connector` when a t
            #
            #   @param permission [Symbol, Anthropic::Models::Beta::Organization::Connectors::BetaConnectorRBACRole::Permission] `allow` (members need not approve each tool call), `ask` (members approve tool c
            #
            #   @param rbac_role_id [String] Tagged ID of the RBAC Role (`rbac_role_` prefix), as the RBAC Roles endpoints li
            #
            #   @param type [Symbol, :connector_rbac_role] Object type. Always `connector_rbac_role`.

            # null when `permission` is `blocked` or `unknown`; otherwise `connector` when a
            # tool-access grant of the role is on this connector or one of its tools, and
            # `all_connectors` when only the role's grant on all connectors grants it. It says
            # where a grant exists, not which grant set the level.
            #
            # @see Anthropic::Models::Beta::Organization::Connectors::BetaConnectorRBACRole#granted_via
            module GrantedVia
              extend Anthropic::Internal::Type::Enum

              ALL_CONNECTORS = :all_connectors
              CONNECTOR = :connector

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # `allow` (members need not approve each tool call), `ask` (members approve tool
            # calls), `blocked` (the role does not grant the connector), `custom` (the role
            # grants some of the connector's tools individually) or `unknown` (this endpoint
            # did not read the role's grants, because the role holds more permissions than
            # this endpoint reads or was no longer found when its grants were read; list them
            # with the List RBAC Role Permissions endpoint).
            #
            # @see Anthropic::Models::Beta::Organization::Connectors::BetaConnectorRBACRole#permission
            module Permission
              extend Anthropic::Internal::Type::Enum

              ALLOW = :allow
              ASK = :ask
              BLOCKED = :blocked
              CUSTOM = :custom
              UNKNOWN = :unknown

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end
      end
    end
  end
end
