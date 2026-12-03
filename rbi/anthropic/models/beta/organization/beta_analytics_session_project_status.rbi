# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module BetaAnalyticsSessionProjectStatus
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Anthropic::Beta::Organization::BetaAnalyticsSessionProjectStatus
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ACTIVE =
            T.let(
              :active,
              Anthropic::Beta::Organization::BetaAnalyticsSessionProjectStatus::TaggedSymbol
            )
          ARCHIVED =
            T.let(
              :archived,
              Anthropic::Beta::Organization::BetaAnalyticsSessionProjectStatus::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Organization::BetaAnalyticsSessionProjectStatus::TaggedSymbol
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
