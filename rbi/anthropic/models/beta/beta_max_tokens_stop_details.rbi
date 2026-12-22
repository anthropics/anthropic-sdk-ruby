# typed: strong

module Anthropic
  module Models
    BetaMaxTokensStopDetails = Beta::BetaMaxTokensStopDetails

    module Beta
      class BetaMaxTokensStopDetails < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaMaxTokensStopDetails,
              Anthropic::Internal::AnyHash
            )
          end

        # Whether this stop has a token.
        sig { returns(Anthropic::Beta::BetaStopDetailsResumption::Variants) }
        attr_accessor :resumption

        sig { returns(Symbol) }
        attr_accessor :type

        # The response reached `max_tokens`.
        sig do
          params(
            resumption:
              T.any(
                Anthropic::Beta::BetaResumptionAvailable::OrHash,
                Anthropic::Beta::BetaResumptionUnavailable::OrHash
              ),
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # Whether this stop has a token.
          resumption:,
          type: :max_tokens
        )
        end

        sig do
          override.returns(
            {
              resumption: Anthropic::Beta::BetaStopDetailsResumption::Variants,
              type: Symbol
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
