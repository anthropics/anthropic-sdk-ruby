# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockSessionListItemMemoryStoreResource < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   Unique identifier of the resource.
          #
          #   @return [String]
          required :id, String

          # @!attribute memory_store_id
          #   ID of the attached memory store (`memstore_...`).
          #
          #   @return [String]
          required :memory_store_id, String

          # @!attribute type
          #
          #   @return [Symbol, :memory_store]
          required :type, const: :memory_store

          # @!method initialize(id:, memory_store_id:, type: :memory_store)
          #   A memory store attached to a `session`, as the list of sessions on Amazon
          #   Bedrock returns it: the type tag and the two IDs only. Retrieve the session to
          #   read the resource's other fields.
          #
          #   @param id [String] Unique identifier of the resource.
          #
          #   @param memory_store_id [String] ID of the attached memory store (`memstore_...`).
          #
          #   @param type [Symbol, :memory_store]
        end
      end
    end
  end
end
