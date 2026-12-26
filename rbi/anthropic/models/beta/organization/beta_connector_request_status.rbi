# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module BetaConnectorRequestStatus
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Anthropic::Beta::Organization::BetaConnectorRequestStatus
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          APPROVED =
            T.let(
              :approved,
              Anthropic::Beta::Organization::BetaConnectorRequestStatus::TaggedSymbol
            )
          DENIED =
            T.let(
              :denied,
              Anthropic::Beta::Organization::BetaConnectorRequestStatus::TaggedSymbol
            )
          PENDING =
            T.let(
              :pending,
              Anthropic::Beta::Organization::BetaConnectorRequestStatus::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Organization::BetaConnectorRequestStatus::TaggedSymbol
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
