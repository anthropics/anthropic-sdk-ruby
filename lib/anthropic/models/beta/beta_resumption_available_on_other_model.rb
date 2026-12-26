# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaResumptionAvailableOnOtherModel < Anthropic::Internal::Type::BaseModel
        # @!attribute token
        #   Opaque token that lets another model take over the turn. Send the request again
        #   with `model` set to a permitted fallback target of the model that refused,
        #   without `fallbacks`, and with `resumption` set to
        #   `{"type": "enabled", "token": "..."}`, using this value as the token. To
        #   continue the turn, end `messages` in all of the complete blocks of the turn. To
        #   start again, send none of them. The token expires 5 minutes after the refusal.
        #
        #   @return [String]
        required :token, String

        # @!attribute type
        #
        #   @return [Symbol, :available_on_other_model]
        required :type, const: :available_on_other_model

        # @!method initialize(token:, type: :available_on_other_model)
        #   This refusal has a token for another model.
        #
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Beta::BetaResumptionAvailableOnOtherModel} for more details.
        #
        #   @param token [String] Opaque token that lets another model take over the turn.
        #
        #   @param type [Symbol, :available_on_other_model]
      end
    end

    BetaResumptionAvailableOnOtherModel = Beta::BetaResumptionAvailableOnOtherModel
  end
end
