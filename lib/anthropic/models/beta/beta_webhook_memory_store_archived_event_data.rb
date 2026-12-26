# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaWebhookMemoryStoreArchivedEventData < Anthropic::Internal::Type::BaseModel
        # @!attribute id
        #   @deprecated Use the field named for the event's resource instead, such as `session_id` on a
        #   session event.
        #
        #   ID of the resource named by the prefix of `type`.
        #
        #   @return [String]
        required :id, String

        # @!attribute memory_store_id
        #   ID of the memory store that triggered the event.
        #
        #   @return [String]
        required :memory_store_id, String

        # @!attribute organization_id
        #
        #   @return [String]
        required :organization_id, String

        # @!attribute type
        #
        #   @return [Symbol, :"memory_store.archived"]
        required :type, const: :"memory_store.archived"

        # @!attribute workspace_id
        #
        #   @return [String]
        required :workspace_id, String

        # @!method initialize(id:, memory_store_id:, organization_id:, workspace_id:, type: :"memory_store.archived")
        #   @param id [String] ID of the resource named by the prefix of `type`.
        #
        #   @param memory_store_id [String] ID of the memory store that triggered the event.
        #
        #   @param organization_id [String]
        #
        #   @param workspace_id [String]
        #
        #   @param type [Symbol, :"memory_store.archived"]
      end
    end

    BetaWebhookMemoryStoreArchivedEventData = Beta::BetaWebhookMemoryStoreArchivedEventData
  end
end
