# typed: strong

module Anthropic
  module Models
    BetaResumptionAvailableOnOtherModel =
      Beta::BetaResumptionAvailableOnOtherModel

    module Beta
      class BetaResumptionAvailableOnOtherModel < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaResumptionAvailableOnOtherModel,
              Anthropic::Internal::AnyHash
            )
          end

        # Opaque token that lets another model take over the turn. Send the request again
        # with `model` set to a permitted fallback target of the model that refused,
        # without `fallbacks`, and with `resumption` set to
        # `{"type": "enabled", "token": "..."}`, using this value as the token. To
        # continue the turn, end `messages` in all of the complete blocks of the turn. To
        # start again, send none of them. The token expires 5 minutes after the refusal.
        sig { returns(String) }
        attr_accessor :token

        sig { returns(Symbol) }
        attr_accessor :type

        # This refusal has a token for another model.
        sig { params(token: String, type: Symbol).returns(T.attached_class) }
        def self.new(
          # Opaque token that lets another model take over the turn. Send the request again
          # with `model` set to a permitted fallback target of the model that refused,
          # without `fallbacks`, and with `resumption` set to
          # `{"type": "enabled", "token": "..."}`, using this value as the token. To
          # continue the turn, end `messages` in all of the complete blocks of the turn. To
          # start again, send none of them. The token expires 5 minutes after the refusal.
          token:,
          type: :available_on_other_model
        )
        end

        sig { override.returns({ token: String, type: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
