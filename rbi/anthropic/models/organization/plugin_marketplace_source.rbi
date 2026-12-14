# typed: strong

module Anthropic
  module Models
    module Organization
      module PluginMarketplaceSource
        extend Anthropic::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Anthropic::Organization::PluginMarketplaceSource)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        DIRECTORY =
          T.let(
            :directory,
            Anthropic::Organization::PluginMarketplaceSource::TaggedSymbol
          )
        GITHUB =
          T.let(
            :github,
            Anthropic::Organization::PluginMarketplaceSource::TaggedSymbol
          )
        GITLAB =
          T.let(
            :gitlab,
            Anthropic::Organization::PluginMarketplaceSource::TaggedSymbol
          )
        MANUAL =
          T.let(
            :manual,
            Anthropic::Organization::PluginMarketplaceSource::TaggedSymbol
          )
        PUBLIC_GIT =
          T.let(
            :public_git,
            Anthropic::Organization::PluginMarketplaceSource::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Anthropic::Organization::PluginMarketplaceSource::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end
