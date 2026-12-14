# typed: strong

module Anthropic
  module Models
    module Organization
      class PluginDeleteParams < Anthropic::Internal::Type::BaseModel
        extend Anthropic::Internal::Type::RequestParameters::Converter
        include Anthropic::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Organization::PluginDeleteParams,
              Anthropic::Internal::AnyHash
            )
          end

        # ID of the Plugin (prefixed `plugin_`).
        sig { returns(String) }
        attr_accessor :plugin_id

        sig do
          params(
            plugin_id: String,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # ID of the Plugin (prefixed `plugin_`).
          plugin_id:,
          request_options: {}
        )
        end

        sig do
          override.returns(
            { plugin_id: String, request_options: Anthropic::RequestOptions }
          )
        end
        def to_hash
        end
      end
    end
  end
end
