# typed: strong

module Anthropic
  module Models
    module Organization
      module PluginReach
        extend Anthropic::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Anthropic::Organization::PluginReach) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        CONTAINED =
          T.let(:contained, Anthropic::Organization::PluginReach::TaggedSymbol)
        PRIVILEGED =
          T.let(:privileged, Anthropic::Organization::PluginReach::TaggedSymbol)
        REMOTE =
          T.let(:remote, Anthropic::Organization::PluginReach::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Anthropic::Organization::PluginReach::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
