# typed: strong

module Anthropic
  module Models
    module Organization
      module Plugins
        class VersionRetrieveParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Organization::Plugins::VersionRetrieveParams,
                Anthropic::Internal::AnyHash
              )
            end

          # ID of the Plugin (prefixed `plugin_`).
          sig { returns(String) }
          attr_accessor :plugin_id

          # ID of the Plugin Version (prefixed `pluginver_`), or `latest` for the newest
          # one.
          sig { returns(String) }
          attr_accessor :version

          # For a `read:org_audit` or `read:compliance_org_data` key created for all of a
          # parent organization's linked organizations: a child organization of that parent
          # to read instead of the organization the key was created in, given as the
          # organization's UUID or its `org_`-prefixed ID. A value that is neither returns a
          # 400; an organization that is not a child of the key's parent, or where the
          # Plugins API is not available, returns a 404. Any other key may pass only its own
          # organization's ID here; another organization returns a 404. A key with no
          # organization of its own must always pass `organization_id`.
          sig { returns(T.nilable(String)) }
          attr_accessor :organization_id

          sig do
            params(
              plugin_id: String,
              version: String,
              organization_id: T.nilable(String),
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # ID of the Plugin (prefixed `plugin_`).
            plugin_id:,
            # ID of the Plugin Version (prefixed `pluginver_`), or `latest` for the newest
            # one.
            version:,
            # For a `read:org_audit` or `read:compliance_org_data` key created for all of a
            # parent organization's linked organizations: a child organization of that parent
            # to read instead of the organization the key was created in, given as the
            # organization's UUID or its `org_`-prefixed ID. A value that is neither returns a
            # 400; an organization that is not a child of the key's parent, or where the
            # Plugins API is not available, returns a 404. Any other key may pass only its own
            # organization's ID here; another organization returns a 404. A key with no
            # organization of its own must always pass `organization_id`.
            organization_id: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                plugin_id: String,
                version: String,
                organization_id: T.nilable(String),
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
