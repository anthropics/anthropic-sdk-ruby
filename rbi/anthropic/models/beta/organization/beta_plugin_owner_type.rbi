# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module BetaPluginOwnerType
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Anthropic::Beta::Organization::BetaPluginOwnerType)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ORGANIZATION =
            T.let(
              :organization,
              Anthropic::Beta::Organization::BetaPluginOwnerType::TaggedSymbol
            )
          USER =
            T.let(
              :user,
              Anthropic::Beta::Organization::BetaPluginOwnerType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Organization::BetaPluginOwnerType::TaggedSymbol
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
