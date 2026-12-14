# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        # Type of an API key.
        module BetaAPIKeyType
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Anthropic::Beta::Organization::BetaAPIKeyType)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          LEGACY_ADMIN =
            T.let(
              :legacy_admin,
              Anthropic::Beta::Organization::BetaAPIKeyType::TaggedSymbol
            )
          LEGACY_WORKSPACE =
            T.let(
              :legacy_workspace,
              Anthropic::Beta::Organization::BetaAPIKeyType::TaggedSymbol
            )
          SERVICE_ACCOUNT =
            T.let(
              :service_account,
              Anthropic::Beta::Organization::BetaAPIKeyType::TaggedSymbol
            )
          USER =
            T.let(
              :user,
              Anthropic::Beta::Organization::BetaAPIKeyType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Organization::BetaAPIKeyType::TaggedSymbol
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
