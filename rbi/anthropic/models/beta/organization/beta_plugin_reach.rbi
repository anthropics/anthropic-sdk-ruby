# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module BetaPluginReach
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Anthropic::Beta::Organization::BetaPluginReach)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CONTAINED =
            T.let(
              :contained,
              Anthropic::Beta::Organization::BetaPluginReach::TaggedSymbol
            )
          PRIVILEGED =
            T.let(
              :privileged,
              Anthropic::Beta::Organization::BetaPluginReach::TaggedSymbol
            )
          REMOTE =
            T.let(
              :remote,
              Anthropic::Beta::Organization::BetaPluginReach::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Organization::BetaPluginReach::TaggedSymbol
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
