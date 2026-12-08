# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaConnectorRequest < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaConnectorRequest,
                Anthropic::Internal::AnyHash
              )
            end

          # Whether a Connector Request Block is set on the connector, so that members
          # cannot ask for it.
          sig { returns(T::Boolean) }
          attr_accessor :blocked

          # ID of the organization's Connector for this listing (prefixed `mcpsrv_`),
          # however it was added. null while the organization has none, including after it
          # removed one.
          sig { returns(T.nilable(String)) }
          attr_accessor :connector_id

          # RFC 3339 datetime string: when the earliest of its current requesters asked.
          sig { returns(Time) }
          attr_accessor :created_at

          # The directory connector the members asked for.
          sig { returns(Anthropic::Beta::Organization::BetaDirectoryConnector) }
          attr_reader :directory_connector

          sig do
            params(
              directory_connector:
                Anthropic::Beta::Organization::BetaDirectoryConnector::OrHash
            ).void
          end
          attr_writer :directory_connector

          # RFC 3339 datetime string: when a member most recently asked.
          sig { returns(Time) }
          attr_accessor :latest_requested_at

          # Identifies the decision that `status` reports (prefixed `rsln_`); the same on
          # every requester that decision answered. null while `pending`, or when that
          # decision was made before decisions had identifiers.
          sig { returns(T.nilable(String)) }
          attr_accessor :resolution_id

          # RFC 3339 datetime string: when the decision that `status` reports was made; null
          # while `pending`.
          sig { returns(T.nilable(Time)) }
          attr_accessor :resolved_at

          # Who made the decision that `status` reports: an `api_actor` for an Admin API
          # key, named even after the key is deleted, or a `user_actor` for an owner in
          # claude.ai. null while `pending`, when the deciding owner has left the
          # organization or deleted their account, or when Anthropic enabled the connector.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Organization::BetaConnectorRequestResolvedBy::Variants
              )
            )
          end
          attr_accessor :resolved_by

          # `pending` while any member is waiting for a decision; otherwise the most recent
          # decision, `approved` or `denied`, whether made through this API or in claude.ai.
          # It reports the requests, not whether the connector is enabled now.
          sig do
            returns(
              Anthropic::Beta::Organization::BetaConnectorRequestStatus::TaggedSymbol
            )
          end
          attr_accessor :status

          # Object type. Always `connector_request`.
          sig { returns(Symbol) }
          attr_accessor :type

          # The requests the organization's current members made for one directory
          # connector, gathered into one object. It has no ID of its own and is addressed by
          # `directory_connector.id`.
          sig do
            params(
              blocked: T::Boolean,
              connector_id: T.nilable(String),
              created_at: Time,
              directory_connector:
                Anthropic::Beta::Organization::BetaDirectoryConnector::OrHash,
              latest_requested_at: Time,
              resolution_id: T.nilable(String),
              resolved_at: T.nilable(Time),
              resolved_by:
                T.nilable(
                  T.any(
                    Anthropic::Beta::Organization::BetaConnectorUserActor::OrHash,
                    Anthropic::Beta::Organization::BetaConnectorAPIActor::OrHash
                  )
                ),
              status:
                Anthropic::Beta::Organization::BetaConnectorRequestStatus::OrSymbol,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Whether a Connector Request Block is set on the connector, so that members
            # cannot ask for it.
            blocked:,
            # ID of the organization's Connector for this listing (prefixed `mcpsrv_`),
            # however it was added. null while the organization has none, including after it
            # removed one.
            connector_id:,
            # RFC 3339 datetime string: when the earliest of its current requesters asked.
            created_at:,
            # The directory connector the members asked for.
            directory_connector:,
            # RFC 3339 datetime string: when a member most recently asked.
            latest_requested_at:,
            # Identifies the decision that `status` reports (prefixed `rsln_`); the same on
            # every requester that decision answered. null while `pending`, or when that
            # decision was made before decisions had identifiers.
            resolution_id:,
            # RFC 3339 datetime string: when the decision that `status` reports was made; null
            # while `pending`.
            resolved_at:,
            # Who made the decision that `status` reports: an `api_actor` for an Admin API
            # key, named even after the key is deleted, or a `user_actor` for an owner in
            # claude.ai. null while `pending`, when the deciding owner has left the
            # organization or deleted their account, or when Anthropic enabled the connector.
            resolved_by:,
            # `pending` while any member is waiting for a decision; otherwise the most recent
            # decision, `approved` or `denied`, whether made through this API or in claude.ai.
            # It reports the requests, not whether the connector is enabled now.
            status:,
            # Object type. Always `connector_request`.
            type: :connector_request
          )
          end

          sig do
            override.returns(
              {
                blocked: T::Boolean,
                connector_id: T.nilable(String),
                created_at: Time,
                directory_connector:
                  Anthropic::Beta::Organization::BetaDirectoryConnector,
                latest_requested_at: Time,
                resolution_id: T.nilable(String),
                resolved_at: T.nilable(Time),
                resolved_by:
                  T.nilable(
                    Anthropic::Beta::Organization::BetaConnectorRequestResolvedBy::Variants
                  ),
                status:
                  Anthropic::Beta::Organization::BetaConnectorRequestStatus::TaggedSymbol,
                type: Symbol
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
