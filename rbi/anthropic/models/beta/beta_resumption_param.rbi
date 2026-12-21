# typed: strong

module Anthropic
  module Models
    BetaResumptionParam = Beta::BetaResumptionParam

    module Beta
      module BetaResumptionParam
        extend Anthropic::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaResumptionEnabled,
              Anthropic::Beta::BetaResumptionDisabled
            )
          end

        module Type
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Anthropic::Beta::BetaResumptionParam::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ENABLED =
            T.let(
              :enabled,
              Anthropic::Beta::BetaResumptionParam::Type::TaggedSymbol
            )
          DISABLED =
            T.let(
              :disabled,
              Anthropic::Beta::BetaResumptionParam::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[Anthropic::Beta::BetaResumptionParam::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        sig do
          override.returns(
            T::Array[Anthropic::Beta::BetaResumptionParam::Variants]
          )
        end
        def self.variants
        end

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        sig do
          params(
            type: Anthropic::Beta::BetaResumptionParam::Type::OrSymbol,
            token: T.nilable(String)
          ).returns(Anthropic::Beta::BetaResumptionParam::Variants)
        end
        def self.new(
          type:,
          # The token in `stop_details.resumption` of the response that this request
          # continues.
          token: nil
        )
        end
      end
    end
  end
end
