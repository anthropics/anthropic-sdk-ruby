# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class ConnectorListParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::ConnectorListParams,
                Anthropic::Internal::AnyHash
              )
            end

          # RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
          sig { returns(T.nilable(Time)) }
          attr_accessor :created_at_gt

          # RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
          sig { returns(T.nilable(Time)) }
          attr_accessor :created_at_gte

          # RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
          sig { returns(T.nilable(Time)) }
          attr_accessor :created_at_lt

          # RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
          sig { returns(T.nilable(Time)) }
          attr_accessor :created_at_lte

          # Only connectors added from these directory listings (prefixed `mcpd_`); at
          # most 100.
          sig { returns(T.nilable(T::Array[String])) }
          attr_accessor :directory_connector_ids

          # Only connectors whose `enabled` switch has this value.
          sig { returns(T.nilable(T::Boolean)) }
          attr_accessor :enabled

          # Only connectors added this way: `directory` or `custom`.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Organization::ConnectorListParams::InstallationSource::OrSymbol
              )
            )
          end
          attr_accessor :installation_source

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
              betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
            ).void
          end
          attr_writer :betas

          sig do
            params(
              created_at_gt: T.nilable(Time),
              created_at_gte: T.nilable(Time),
              created_at_lt: T.nilable(Time),
              created_at_lte: T.nilable(Time),
              directory_connector_ids: T.nilable(T::Array[String]),
              enabled: T.nilable(T::Boolean),
              installation_source:
                T.nilable(
                  Anthropic::Beta::Organization::ConnectorListParams::InstallationSource::OrSymbol
                ),
              limit: Integer,
              organization_id: T.nilable(String),
              page: T.nilable(String),
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
            created_at_gt: nil,
            # RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
            created_at_gte: nil,
            # RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
            created_at_lt: nil,
            # RFC 3339 timestamp bound; combine [gte], [gt], [lte], [lt].
            created_at_lte: nil,
            # Only connectors added from these directory listings (prefixed `mcpd_`); at
            # most 100.
            directory_connector_ids: nil,
            # Only connectors whose `enabled` switch has this value.
            enabled: nil,
            # Only connectors added this way: `directory` or `custom`.
            installation_source: nil,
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
                created_at_gt: T.nilable(Time),
                created_at_gte: T.nilable(Time),
                created_at_lt: T.nilable(Time),
                created_at_lte: T.nilable(Time),
                directory_connector_ids: T.nilable(T::Array[String]),
                enabled: T.nilable(T::Boolean),
                installation_source:
                  T.nilable(
                    Anthropic::Beta::Organization::ConnectorListParams::InstallationSource::OrSymbol
                  ),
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

          # Only connectors added this way: `directory` or `custom`.
          module InstallationSource
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Organization::ConnectorListParams::InstallationSource
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            CUSTOM =
              T.let(
                :custom,
                Anthropic::Beta::Organization::ConnectorListParams::InstallationSource::TaggedSymbol
              )
            DIRECTORY =
              T.let(
                :directory,
                Anthropic::Beta::Organization::ConnectorListParams::InstallationSource::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Organization::ConnectorListParams::InstallationSource::TaggedSymbol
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
