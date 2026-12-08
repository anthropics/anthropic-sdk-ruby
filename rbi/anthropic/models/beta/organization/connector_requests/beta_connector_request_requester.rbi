# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ConnectorRequests
          class BetaConnectorRequestRequester < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::ConnectorRequests::BetaConnectorRequestRequester,
                  Anthropic::Internal::AnyHash
                )
              end

            # The member who asked, as a `user_actor`.
            sig do
              returns(
                Anthropic::Beta::Organization::ConnectorRequests::BetaConnectorRequestRequester::Actor::Variants
              )
            end
            attr_accessor :actor

            # RFC 3339 datetime string: when the member asked.
            sig { returns(Time) }
            attr_accessor :created_at

            # The Connector Request this entry belongs to: the directory connector's ID
            # (prefixed `mcpd_`).
            sig { returns(String) }
            attr_accessor :directory_connector_id

            # Identifies the decision that answered this request (prefixed `rsln_`), as on a
            # Connector Request's `resolution_id`, and null in the same cases.
            sig { returns(T.nilable(String)) }
            attr_accessor :resolution_id

            # RFC 3339 datetime string: when this request was decided; null while `pending`.
            sig { returns(T.nilable(Time)) }
            attr_accessor :resolved_at

            # Who decided this request, as on a Connector Request's `resolved_by`, and null in
            # the same cases.
            sig do
              returns(
                T.nilable(
                  Anthropic::Beta::Organization::BetaConnectorRequestResolvedBy::Variants
                )
              )
            end
            attr_accessor :resolved_by

            # `pending` until this request is decided, then `approved` or `denied`.
            sig do
              returns(
                Anthropic::Beta::Organization::BetaConnectorRequestStatus::TaggedSymbol
              )
            end
            attr_accessor :status

            # Object type. Always `connector_request_requester`.
            sig { returns(Symbol) }
            attr_accessor :type

            # One member's request for the connector, listed under its Connector Request. A
            # member who asked again after a decision appears once per request. It has no ID.
            sig do
              params(
                actor:
                  T.any(
                    Anthropic::Beta::Organization::BetaConnectorUserActor::OrHash,
                    Anthropic::Beta::Organization::BetaConnectorAPIActor::OrHash
                  ),
                created_at: Time,
                directory_connector_id: String,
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
              # The member who asked, as a `user_actor`.
              actor:,
              # RFC 3339 datetime string: when the member asked.
              created_at:,
              # The Connector Request this entry belongs to: the directory connector's ID
              # (prefixed `mcpd_`).
              directory_connector_id:,
              # Identifies the decision that answered this request (prefixed `rsln_`), as on a
              # Connector Request's `resolution_id`, and null in the same cases.
              resolution_id:,
              # RFC 3339 datetime string: when this request was decided; null while `pending`.
              resolved_at:,
              # Who decided this request, as on a Connector Request's `resolved_by`, and null in
              # the same cases.
              resolved_by:,
              # `pending` until this request is decided, then `approved` or `denied`.
              status:,
              # Object type. Always `connector_request_requester`.
              type: :connector_request_requester
            )
            end

            sig do
              override.returns(
                {
                  actor:
                    Anthropic::Beta::Organization::ConnectorRequests::BetaConnectorRequestRequester::Actor::Variants,
                  created_at: Time,
                  directory_connector_id: String,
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

            # The member who asked, as a `user_actor`.
            module Actor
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
                      Anthropic::Beta::Organization::ConnectorRequests::BetaConnectorRequestRequester::Actor::Type
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                USER_ACTOR =
                  T.let(
                    :user_actor,
                    Anthropic::Beta::Organization::ConnectorRequests::BetaConnectorRequestRequester::Actor::Type::TaggedSymbol
                  )
                API_ACTOR =
                  T.let(
                    :api_actor,
                    Anthropic::Beta::Organization::ConnectorRequests::BetaConnectorRequestRequester::Actor::Type::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Anthropic::Beta::Organization::ConnectorRequests::BetaConnectorRequestRequester::Actor::Type::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Organization::ConnectorRequests::BetaConnectorRequestRequester::Actor::Variants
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
                    Anthropic::Beta::Organization::ConnectorRequests::BetaConnectorRequestRequester::Actor::Type::OrSymbol,
                  email_address: T.nilable(String),
                  name: T.nilable(String),
                  user_id: String,
                  api_key_id: String
                ).returns(
                  Anthropic::Beta::Organization::ConnectorRequests::BetaConnectorRequestRequester::Actor::Variants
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
end
