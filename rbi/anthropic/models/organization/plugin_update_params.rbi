# typed: strong

module Anthropic
  module Models
    module Organization
      class PluginUpdateParams < Anthropic::Internal::Type::BaseModel
        extend Anthropic::Internal::Type::RequestParameters::Converter
        include Anthropic::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Organization::PluginUpdateParams,
              Anthropic::Internal::AnyHash
            )
          end

        # ID of the Plugin (prefixed `plugin_`).
        sig { returns(String) }
        attr_accessor :plugin_id

        # Serve this version of the Plugin (prefixed `pluginver_`) and pin the served
        # version to it; `latest` is not accepted.
        sig { returns(String) }
        attr_accessor :served_version_id

        sig do
          params(
            plugin_id: String,
            served_version_id: String,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # ID of the Plugin (prefixed `plugin_`).
          plugin_id:,
          # Serve this version of the Plugin (prefixed `pluginver_`) and pin the served
          # version to it; `latest` is not accepted.
          served_version_id:,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              plugin_id: String,
              served_version_id: String,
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
