# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Connectors
          class RBACRoleListParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::Connectors::RBACRoleListParams,
                  Anthropic::Internal::AnyHash
                )
              end

            # ID of the Connector (prefixed `mcpsrv_`).
            sig { returns(String) }
            attr_accessor :connector_id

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
                connector_id: String,
                limit: Integer,
                organization_id: T.nilable(String),
                page: T.nilable(String),
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(T.attached_class)
            end
            def self.new(
              # ID of the Connector (prefixed `mcpsrv_`).
              connector_id:,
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
              # This endpoint is in beta: requests must send `ce-connectors-2026-09-16` in this
              # header.
              betas: nil,
              request_options: {}
            )
            end

            sig do
              override.returns(
                {
                  connector_id: String,
                  limit: Integer,
                  organization_id: T.nilable(String),
                  page: T.nilable(String),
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
