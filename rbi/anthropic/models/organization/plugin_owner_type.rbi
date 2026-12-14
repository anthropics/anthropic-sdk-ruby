# typed: strong

module Anthropic
  module Models
    module Organization
      module PluginOwnerType
        extend Anthropic::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Anthropic::Organization::PluginOwnerType)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ORGANIZATION =
          T.let(
            :organization,
            Anthropic::Organization::PluginOwnerType::TaggedSymbol
          )
        USER =
          T.let(:user, Anthropic::Organization::PluginOwnerType::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Anthropic::Organization::PluginOwnerType::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
