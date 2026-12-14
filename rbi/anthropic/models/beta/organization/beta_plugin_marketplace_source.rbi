# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module BetaPluginMarketplaceSource
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Anthropic::Beta::Organization::BetaPluginMarketplaceSource
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          DIRECTORY =
            T.let(
              :directory,
              Anthropic::Beta::Organization::BetaPluginMarketplaceSource::TaggedSymbol
            )
          GITHUB =
            T.let(
              :github,
              Anthropic::Beta::Organization::BetaPluginMarketplaceSource::TaggedSymbol
            )
          GITLAB =
            T.let(
              :gitlab,
              Anthropic::Beta::Organization::BetaPluginMarketplaceSource::TaggedSymbol
            )
          MANUAL =
            T.let(
              :manual,
              Anthropic::Beta::Organization::BetaPluginMarketplaceSource::TaggedSymbol
            )
          PUBLIC_GIT =
            T.let(
              :public_git,
              Anthropic::Beta::Organization::BetaPluginMarketplaceSource::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Organization::BetaPluginMarketplaceSource::TaggedSymbol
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
