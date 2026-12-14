# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Plugins
          # @see Anthropic::Resources::Beta::Organization::Plugins::InstallationSettings#update
          class InstallationSettingUpdateParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            # @!attribute plugin_id
            #   ID of the Plugin (prefixed `plugin_`).
            #
            #   @return [String]
            required :plugin_id, String

            # @!attribute target
            #   The target whose setting is written: the literal `organization` for the Plugin's
            #   organization-wide setting, or an RBAC Group's ID (prefixed `rbac_group_`) for
            #   that group's own setting. Writing the `organization` target stops the Plugin
            #   from inheriting its marketplace's default, even when the value written equals
            #   that default.
            #
            #   @return [String]
            required :target, String

            # @!attribute installation_preference
            #   The installation setting the target is to hold for this Plugin: one of
            #   `required`, `auto_install`, `available`, `not_available`.
            #
            #   @return [Symbol, Anthropic::Models::Beta::Organization::BetaPluginInstallationPreference]
            required :installation_preference,
                     enum: -> { Anthropic::Beta::Organization::BetaPluginInstallationPreference }

            # @!attribute betas
            #   Optional header to specify the beta version(s) you want to use.
            #
            #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
            optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

            # @!method initialize(plugin_id:, target:, installation_preference:, betas: nil, request_options: {})
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Organization::Plugins::InstallationSettingUpdateParams}
            #   for more details.
            #
            #   @param plugin_id [String] ID of the Plugin (prefixed `plugin_`).
            #
            #   @param target [String] The target whose setting is written: the literal `organization` for the…
            #
            #   @param installation_preference [Symbol, Anthropic::Models::Beta::Organization::BetaPluginInstallationPreference] The installation setting the target is to hold for this Plugin: one of…
            #
            #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Optional header to specify the beta version(s) you want to use.
            #
            #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
          end
        end
      end
    end
  end
end
