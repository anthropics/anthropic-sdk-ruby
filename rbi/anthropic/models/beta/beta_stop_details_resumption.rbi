# typed: strong

module Anthropic
  module Models
    BetaStopDetailsResumption = Beta::BetaStopDetailsResumption

    module Beta
      module BetaStopDetailsResumption
        extend Anthropic::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaResumptionAvailable,
              Anthropic::Beta::BetaResumptionUnavailable
            )
          end

        module Type
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Anthropic::Beta::BetaStopDetailsResumption::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          AVAILABLE =
            T.let(
              :available,
              Anthropic::Beta::BetaStopDetailsResumption::Type::TaggedSymbol
            )
          UNAVAILABLE =
            T.let(
              :unavailable,
              Anthropic::Beta::BetaStopDetailsResumption::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::BetaStopDetailsResumption::Type::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        sig do
          override.returns(
            T::Array[Anthropic::Beta::BetaStopDetailsResumption::Variants]
          )
        end
        def self.variants
        end

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        sig do
          params(
            type: Anthropic::Beta::BetaStopDetailsResumption::Type::OrSymbol,
            token: String
          ).returns(Anthropic::Beta::BetaStopDetailsResumption::Variants)
        end
        def self.new(
          type:,
          # Opaque token that continues the turn. Send the request again with the response's
          # content at the end of `messages` in an `assistant` message, and `resumption` set
          # to `{"type": "enabled", "token": "..."}`, using this value as the token.
          #
          # Store the token and send it back unchanged, within 24 hours. It can be far
          # larger than the rest of the response, and its size and encoding can change.
          token: nil
        )
        end
      end
    end
  end
end
