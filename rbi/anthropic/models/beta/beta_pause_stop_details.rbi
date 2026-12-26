# typed: strong

module Anthropic
  module Models
    BetaPauseStopDetails = Beta::BetaPauseStopDetails

    module Beta
      class BetaPauseStopDetails < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaPauseStopDetails,
              Anthropic::Internal::AnyHash
            )
          end

        # Whether this stop has a token.
        sig { returns(Anthropic::Beta::BetaStopDetailsResumption::Variants) }
        attr_accessor :resumption

        sig { returns(Symbol) }
        attr_accessor :type

        # The server paused the turn. The caller continues it by sending the request again
        # with the response's content at the end of `messages` in an `assistant` message.
        # That request also sends the token, or disables `resumption`.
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
          type: :pause_turn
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
