# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ConnectorRequests
          class RequesterListParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::ConnectorRequests::RequesterListParams,
                  Anthropic::Internal::AnyHash
                )
              end

            # ID of the connector's listing in the connector directory (prefixed `mcpd_`), the
            # same ID as `directory_connector.id` on Connector Requests and Connector Request
            # Blocks.
            sig { returns(String) }
            attr_accessor :directory_connector_id

            # Only these members' requests (user IDs, prefixed `user_`); at most 100.
            sig { returns(T.nilable(T::Array[String])) }
            attr_accessor :actor_ids

            # Page size; default 20, max 100.
            sig { returns(T.nilable(Integer)) }
            attr_reader :limit

            sig { params(limit: Integer).void }
            attr_writer :limit

            # For a `read:compliance_org_data` or `read:org_audit` key created for all of a
            # parent organization's linked organizations: a child organization of that parent
            # to read instead of the organization the key was created in, given as the
            # organization's UUID or its `org_`-prefixed ID. A value that is neither returns a
            # 400; an organization that is not a child of the key's parent, or where the
            # Connectors API is not available, returns a 404. Any other key may pass only its
            # own organization's ID here; another organization returns a 404. A key with no
            # organization of its own must always pass `organization_id`.
            sig { returns(T.nilable(String)) }
            attr_accessor :organization_id

            # Opaque cursor from a previous response's `next_page`.
            sig { returns(T.nilable(String)) }
            attr_accessor :page

            # Only the requests these decisions answered (`resolution_id` values, prefixed
            # `rsln_`); at most 100.
            sig { returns(T.nilable(T::Array[String])) }
            attr_accessor :resolution_ids

            # Only requests with these statuses. Omit for all.
            sig do
              returns(
                T.nilable(
                  T::Array[
                    Anthropic::Beta::Organization::BetaConnectorRequestStatus::OrSymbol
                  ]
                )
              )
            end
            attr_accessor :status

            # This endpoint is in beta: requests must send `ce-connectors-2026-09-16` in this
            # header.
            sig do
              returns(
                T.nilable(
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
                )
              )
            end
            attr_reader :betas

            sig do
              params(
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
              ).void
            end
            attr_writer :betas

            sig do
              params(
                directory_connector_id: String,
                actor_ids: T.nilable(T::Array[String]),
                limit: Integer,
                organization_id: T.nilable(String),
                page: T.nilable(String),
                resolution_ids: T.nilable(T::Array[String]),
                status:
                  T.nilable(
                    T::Array[
                      Anthropic::Beta::Organization::BetaConnectorRequestStatus::OrSymbol
                    ]
                  ),
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(T.attached_class)
            end
            def self.new(
              # ID of the connector's listing in the connector directory (prefixed `mcpd_`), the
              # same ID as `directory_connector.id` on Connector Requests and Connector Request
              # Blocks.
              directory_connector_id:,
              # Only these members' requests (user IDs, prefixed `user_`); at most 100.
              actor_ids: nil,
              # Page size; default 20, max 100.
              limit: nil,
              # For a `read:compliance_org_data` or `read:org_audit` key created for all of a
              # parent organization's linked organizations: a child organization of that parent
              # to read instead of the organization the key was created in, given as the
              # organization's UUID or its `org_`-prefixed ID. A value that is neither returns a
              # 400; an organization that is not a child of the key's parent, or where the
              # Connectors API is not available, returns a 404. Any other key may pass only its
              # own organization's ID here; another organization returns a 404. A key with no
              # organization of its own must always pass `organization_id`.
              organization_id: nil,
              # Opaque cursor from a previous response's `next_page`.
              page: nil,
              # Only the requests these decisions answered (`resolution_id` values, prefixed
              # `rsln_`); at most 100.
              resolution_ids: nil,
              # Only requests with these statuses. Omit for all.
              status: nil,
              # This endpoint is in beta: requests must send `ce-connectors-2026-09-16` in this
              # header.
              betas: nil,
              request_options: {}
            )
            end

            sig do
              override.returns(
                {
                  directory_connector_id: String,
                  actor_ids: T.nilable(T::Array[String]),
                  limit: Integer,
                  organization_id: T.nilable(String),
                  page: T.nilable(String),
                  resolution_ids: T.nilable(T::Array[String]),
                  status:
                    T.nilable(
                      T::Array[
                        Anthropic::Beta::Organization::BetaConnectorRequestStatus::OrSymbol
                      ]
                    ),
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions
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
end
