# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Plugins
          class InstallationSettingUpdateParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::Plugins::InstallationSettingUpdateParams,
                  Anthropic::Internal::AnyHash
                )
              end

            # ID of the Plugin (prefixed `plugin_`).
            sig { returns(String) }
            attr_accessor :plugin_id

            # The target whose setting is written: the literal `organization` for the Plugin's
            # organization-wide setting, or an RBAC Group's ID (prefixed `rbac_group_`) for
            # that group's own setting. Writing the `organization` target stops the Plugin
            # from inheriting its marketplace's default, even when the value written equals
            # that default.
            sig { returns(String) }
            attr_accessor :target

            # The installation setting the target is to hold for this Plugin: one of
            # `required`, `auto_install`, `available`, `not_available`.
            sig do
              returns(
                Anthropic::Beta::Organization::BetaPluginInstallationPreference::OrSymbol
              )
            end
            attr_accessor :installation_preference

            # Optional header to specify the beta version(s) you want to use.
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
                plugin_id: String,
                target: String,
                installation_preference:
                  Anthropic::Beta::Organization::BetaPluginInstallationPreference::OrSymbol,
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(T.attached_class)
            end
            def self.new(
              # ID of the Plugin (prefixed `plugin_`).
              plugin_id:,
              # The target whose setting is written: the literal `organization` for the Plugin's
              # organization-wide setting, or an RBAC Group's ID (prefixed `rbac_group_`) for
              # that group's own setting. Writing the `organization` target stops the Plugin
              # from inheriting its marketplace's default, even when the value written equals
              # that default.
              target:,
              # The installation setting the target is to hold for this Plugin: one of
              # `required`, `auto_install`, `available`, `not_available`.
              installation_preference:,
              # Optional header to specify the beta version(s) you want to use.
              betas: nil,
              request_options: {}
            )
            end

            sig do
              override.returns(
                {
                  plugin_id: String,
                  target: String,
                  installation_preference:
                    Anthropic::Beta::Organization::BetaPluginInstallationPreference::OrSymbol,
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
