# typed: strong

module Anthropic
  module Models
    module Organization
      # Type of an API key.
      module APIKeyType
        extend Anthropic::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Anthropic::Organization::APIKeyType) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        LEGACY_ADMIN =
          T.let(
            :legacy_admin,
            Anthropic::Organization::APIKeyType::TaggedSymbol
          )
        LEGACY_WORKSPACE =
          T.let(
            :legacy_workspace,
            Anthropic::Organization::APIKeyType::TaggedSymbol
          )
        SERVICE_ACCOUNT =
          T.let(
            :service_account,
            Anthropic::Organization::APIKeyType::TaggedSymbol
          )
        USER = T.let(:user, Anthropic::Organization::APIKeyType::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Anthropic::Organization::APIKeyType::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
