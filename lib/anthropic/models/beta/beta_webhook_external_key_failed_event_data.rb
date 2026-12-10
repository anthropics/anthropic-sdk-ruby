# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaWebhookExternalKeyFailedEventData < Anthropic::Internal::Type::BaseModel
        # @!attribute id
        #   @deprecated Use the field named for the event's resource instead, such as `session_id` on a
        #   session event.
        #
        #   ID of the resource named by the prefix of `type`.
        #
        #   @return [String]
        required :id, String

        # @!attribute external_key_id
        #   ID (`ekey_...`) of the external key that stopped working or works again.
        #
        #   @return [String]
        required :external_key_id, String

        # @!attribute organization_id
        #
        #   @return [String]
        required :organization_id, String

        # @!attribute type
        #
        #   @return [Symbol, :"external_key.failed"]
        required :type, const: :"external_key.failed"

        # @!method initialize(id:, external_key_id:, organization_id:, type: :"external_key.failed")
        #   @param id [String] ID of the resource named by the prefix of `type`.
        #
        #   @param external_key_id [String] ID (`ekey_...`) of the external key that stopped working or works again.
        #
        #   @param organization_id [String]
        #
        #   @param type [Symbol, :"external_key.failed"]
      end
    end

    BetaWebhookExternalKeyFailedEventData = Beta::BetaWebhookExternalKeyFailedEventData
  end
end
