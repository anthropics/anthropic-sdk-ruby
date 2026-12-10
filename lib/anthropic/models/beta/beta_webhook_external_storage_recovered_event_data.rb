# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaWebhookExternalStorageRecoveredEventData < Anthropic::Internal::Type::BaseModel
        # @!attribute id
        #   @deprecated Use the field named for the event's resource instead, such as `session_id` on a
        #   session event.
        #
        #   ID of the resource named by the prefix of `type`.
        #
        #   @return [String]
        required :id, String

        # @!attribute external_storage_id
        #   ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check
        #   or passes it again.
        #
        #   @return [String]
        required :external_storage_id, String

        # @!attribute organization_id
        #
        #   @return [String]
        required :organization_id, String

        # @!attribute type
        #
        #   @return [Symbol, :"external_storage.recovered"]
        required :type, const: :"external_storage.recovered"

        # @!method initialize(id:, external_storage_id:, organization_id:, type: :"external_storage.recovered")
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Beta::BetaWebhookExternalStorageRecoveredEventData} for more
        #   details.
        #
        #   @param id [String] ID of the resource named by the prefix of `type`.
        #
        #   @param external_storage_id [String] ID (`estrg_...`) of the External Storage whose bucket failed Anthropic's check…
        #
        #   @param organization_id [String]
        #
        #   @param type [Symbol, :"external_storage.recovered"]
      end
    end

    BetaWebhookExternalStorageRecoveredEventData = Beta::BetaWebhookExternalStorageRecoveredEventData
  end
end
