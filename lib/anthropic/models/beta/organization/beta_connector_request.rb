# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # @see Anthropic::Resources::Beta::Organization::ConnectorRequests#retrieve
        class BetaConnectorRequest < Anthropic::Internal::Type::BaseModel
          # @!attribute blocked
          #   Whether a Connector Request Block is set on the connector, so that members
          #   cannot ask for it.
          #
          #   @return [Boolean]
          required :blocked, Anthropic::Internal::Type::Boolean

          # @!attribute connector_id
          #   ID of the organization's Connector for this listing (prefixed `mcpsrv_`),
          #   however it was added. null while the organization has none, including after it
          #   removed one.
          #
          #   @return [String, nil]
          required :connector_id, String, nil?: true

          # @!attribute created_at
          #   RFC 3339 datetime string: when the earliest of its current requesters asked.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute directory_connector
          #   The directory connector the members asked for.
          #
          #   @return [Anthropic::Models::Beta::Organization::BetaDirectoryConnector]
          required :directory_connector, -> { Anthropic::Beta::Organization::BetaDirectoryConnector }

          # @!attribute latest_requested_at
          #   RFC 3339 datetime string: when a member most recently asked.
          #
          #   @return [Time]
          required :latest_requested_at, Time

          # @!attribute resolution_id
          #   Identifies the decision that `status` reports (prefixed `rsln_`); the same on
          #   every requester that decision answered. null while `pending`, or when that
          #   decision was made before decisions had identifiers.
          #
          #   @return [String, nil]
          required :resolution_id, String, nil?: true

          # @!attribute resolved_at
          #   RFC 3339 datetime string: when the decision that `status` reports was made; null
          #   while `pending`.
          #
          #   @return [Time, nil]
          required :resolved_at, Time, nil?: true

          # @!attribute resolved_by
          #   Who made the decision that `status` reports: an `api_actor` for an Admin API
          #   key, named even after the key is deleted, or a `user_actor` for an owner in
          #   claude.ai. null while `pending`, when the deciding owner has left the
          #   organization or deleted their account, or when Anthropic enabled the connector.
          #
          #   @return [Anthropic::Models::Beta::Organization::BetaConnectorUserActor, Anthropic::Models::Beta::Organization::BetaConnectorAPIActor, nil]
          required :resolved_by,
                   union: -> { Anthropic::Beta::Organization::BetaConnectorRequestResolvedBy },
                   nil?: true

          # @!attribute status
          #   `pending` while any member is waiting for a decision; otherwise the most recent
          #   decision, `approved` or `denied`, whether made through this API or in claude.ai.
          #   It reports the requests, not whether the connector is enabled now.
          #
          #   @return [Symbol, Anthropic::Models::Beta::Organization::BetaConnectorRequestStatus]
          required :status, enum: -> { Anthropic::Beta::Organization::BetaConnectorRequestStatus }

          # @!attribute type
          #   Object type. Always `connector_request`.
          #
          #   @return [Symbol, :connector_request]
          required :type, const: :connector_request

          # @!method initialize(blocked:, connector_id:, created_at:, directory_connector:, latest_requested_at:, resolution_id:, resolved_at:, resolved_by:, status:, type: :connector_request)
          #   The requests the organization's current members made for one directory
          #   connector, gathered into one object. It has no ID of its own and is addressed by
          #   `directory_connector.id`.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::BetaConnectorRequest} for more details.
          #
          #   @param blocked [Boolean] Whether a Connector Request Block is set on the connector, so that members canno
          #
          #   @param connector_id [String, nil] ID of the organization's Connector for this listing (prefixed `mcpsrv_`), howeve
          #
          #   @param created_at [Time] RFC 3339 datetime string: when the earliest of its current requesters asked.
          #
          #   @param directory_connector [Anthropic::Models::Beta::Organization::BetaDirectoryConnector] The directory connector the members asked for.
          #
          #   @param latest_requested_at [Time] RFC 3339 datetime string: when a member most recently asked.
          #
          #   @param resolution_id [String, nil] Identifies the decision that `status` reports (prefixed `rsln_`); the same on ev
          #
          #   @param resolved_at [Time, nil] RFC 3339 datetime string: when the decision that `status` reports was made; null
          #
          #   @param resolved_by [Anthropic::Models::Beta::Organization::BetaConnectorUserActor, Anthropic::Models::Beta::Organization::BetaConnectorAPIActor, nil] Who made the decision that `status` reports: an `api_actor` for an Admin API key
          #
          #   @param status [Symbol, Anthropic::Models::Beta::Organization::BetaConnectorRequestStatus] `pending` while any member is waiting for a decision; otherwise the most recent
          #
          #   @param type [Symbol, :connector_request] Object type. Always `connector_request`.
        end
      end
    end
  end
end
