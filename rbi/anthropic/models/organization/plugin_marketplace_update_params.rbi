# typed: strong

module Anthropic
  module Models
    module Organization
      class PluginMarketplaceUpdateParams < Anthropic::Internal::Type::BaseModel
        extend Anthropic::Internal::Type::RequestParameters::Converter
        include Anthropic::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Organization::PluginMarketplaceUpdateParams,
              Anthropic::Internal::AnyHash
            )
          end

        # ID of the plugin marketplace (prefixed `marketplace_`).
        sig { returns(String) }
        attr_accessor :marketplace_id

        # The organization-wide installation setting every Plugin in the marketplace
        # without one of its own gets: one of `required`, `auto_install`, `available`,
        # `not_available`. Once set it can be changed but not removed.
        sig do
          returns(
            Anthropic::Organization::PluginInstallationPreference::OrSymbol
          )
        end
        attr_accessor :default_installation_preference

        sig do
          params(
            marketplace_id: String,
            default_installation_preference:
              Anthropic::Organization::PluginInstallationPreference::OrSymbol,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # ID of the plugin marketplace (prefixed `marketplace_`).
          marketplace_id:,
          # The organization-wide installation setting every Plugin in the marketplace
          # without one of its own gets: one of `required`, `auto_install`, `available`,
          # `not_available`. Once set it can be changed but not removed.
          default_installation_preference:,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              marketplace_id: String,
              default_installation_preference:
                Anthropic::Organization::PluginInstallationPreference::OrSymbol,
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
