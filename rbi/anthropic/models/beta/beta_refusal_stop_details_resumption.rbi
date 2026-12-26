# typed: strong

module Anthropic
  module Models
    BetaRefusalStopDetailsResumption = Beta::BetaRefusalStopDetailsResumption

    module Beta
      module BetaRefusalStopDetailsResumption
        extend Anthropic::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaResumptionAvailableOnOtherModel,
              Anthropic::Beta::BetaResumptionUnavailable
            )
          end

        module Type
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Anthropic::Beta::BetaRefusalStopDetailsResumption::Type
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          AVAILABLE_ON_OTHER_MODEL =
            T.let(
              :available_on_other_model,
              Anthropic::Beta::BetaRefusalStopDetailsResumption::Type::TaggedSymbol
            )
          UNAVAILABLE =
            T.let(
              :unavailable,
              Anthropic::Beta::BetaRefusalStopDetailsResumption::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::BetaRefusalStopDetailsResumption::Type::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        sig do
          override.returns(
            T::Array[
              Anthropic::Beta::BetaRefusalStopDetailsResumption::Variants
            ]
          )
        end
        def self.variants
        end

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        sig do
          params(
            type:
              Anthropic::Beta::BetaRefusalStopDetailsResumption::Type::OrSymbol,
            token: String
          ).returns(Anthropic::Beta::BetaRefusalStopDetailsResumption::Variants)
        end
        def self.new(
          type:,
          # Opaque token that lets another model take over the turn. Send the request again
          # with `model` set to a permitted fallback target of the model that refused,
          # without `fallbacks`, and with `resumption` set to
          # `{"type": "enabled", "token": "..."}`, using this value as the token. To
          # continue the turn, end `messages` in all of the complete blocks of the turn. To
          # start again, send none of them. The token expires 5 minutes after the refusal.
          token: nil
        )
        end
      end
    end
  end
end
