# typed: strong

module Anthropic
  module Models
    module Organization
      module PluginInstallationPreference
        extend Anthropic::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Anthropic::Organization::PluginInstallationPreference)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        AUTO_INSTALL =
          T.let(
            :auto_install,
            Anthropic::Organization::PluginInstallationPreference::TaggedSymbol
          )
        AVAILABLE =
          T.let(
            :available,
            Anthropic::Organization::PluginInstallationPreference::TaggedSymbol
          )
        NOT_AVAILABLE =
          T.let(
            :not_available,
            Anthropic::Organization::PluginInstallationPreference::TaggedSymbol
          )
        REQUIRED =
          T.let(
            :required,
            Anthropic::Organization::PluginInstallationPreference::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Anthropic::Organization::PluginInstallationPreference::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end
