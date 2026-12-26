# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaConnectorAPIActor < Anthropic::Internal::Type::BaseModel
          # @!attribute api_key_id
          #   Tagged ID of the API key (`apikey_` prefix).
          #
          #   @return [String]
          required :api_key_id, String

          # @!attribute type
          #   Actor type. Always `api_actor`.
          #
          #   @return [Symbol, :api_actor]
          required :type, const: :api_actor

          # @!method initialize(api_key_id:, type: :api_actor)
          #   The Admin API key that acted, identified by its ID.
          #
          #   @param api_key_id [String] Tagged ID of the API key (`apikey_` prefix).
          #
          #   @param type [Symbol, :api_actor] Actor type. Always `api_actor`.
        end
      end
    end
  end
end
