# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module BetaPluginInstallationPreference
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Anthropic::Beta::Organization::BetaPluginInstallationPreference
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          AUTO_INSTALL =
            T.let(
              :auto_install,
              Anthropic::Beta::Organization::BetaPluginInstallationPreference::TaggedSymbol
            )
          AVAILABLE =
            T.let(
              :available,
              Anthropic::Beta::Organization::BetaPluginInstallationPreference::TaggedSymbol
            )
          NOT_AVAILABLE =
            T.let(
              :not_available,
              Anthropic::Beta::Organization::BetaPluginInstallationPreference::TaggedSymbol
            )
          REQUIRED =
            T.let(
              :required,
              Anthropic::Beta::Organization::BetaPluginInstallationPreference::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Organization::BetaPluginInstallationPreference::TaggedSymbol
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
