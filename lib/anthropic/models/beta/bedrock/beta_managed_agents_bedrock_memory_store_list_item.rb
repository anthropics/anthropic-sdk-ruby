# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        # @see Anthropic::Resources::Beta::Bedrock::BedrockMemoryStores#list
        class BetaManagedAgentsBedrockMemoryStoreListItem < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   The unique ID of the memory store (`memstore_...`). Use it to attach the store
          #   to a session.
          #
          #   @return [String]
          required :id, String

          # @!attribute archived_at
          #   When the memory store was archived. Null if it hasn't been.
          #
          #   @return [Time, nil]
          required :archived_at, Time, nil?: true

          # @!attribute created_at
          #   When the memory store was created.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute created_by_me
          #   True when the caller that made this list request created the memory store.
          #   Otherwise false.
          #
          #   @return [Boolean]
          required :created_by_me, Anthropic::Internal::Type::Boolean

          # @!attribute name
          #   Human-readable name for the store.
          #
          #   @return [String]
          required :name, String

          # @!attribute resource_arn
          #   ARN of the memory store itself, not of an IAM role. It never changes. Null for a
          #   store that was created without one.
          #
          #   @return [String, nil]
          required :resource_arn, String, nil?: true

          # @!attribute type
          #
          #   @return [Symbol, :memory_store]
          required :type, const: :memory_store

          # @!attribute updated_at
          #   When the memory store was last changed. Archiving the store sets it too, the
          #   first time only.
          #
          #   @return [Time]
          required :updated_at, Time

          # @!method initialize(id:, archived_at:, created_at:, created_by_me:, name:, resource_arn:, updated_at:, type: :memory_store)
          #   A `memory_store` on Amazon Bedrock, as the list of memory stores returns it.
          #   This item has only these fields. To read the other fields, such as
          #   `description`, `metadata` and `backend`, retrieve the store by its `id`.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreListItem}
          #   for more details.
          #
          #   @param id [String] The unique ID of the memory store (`memstore_...`). Use it to attach the store t
          #
          #   @param archived_at [Time, nil] When the memory store was archived. Null if it hasn't been.
          #
          #   @param created_at [Time] When the memory store was created.
          #
          #   @param created_by_me [Boolean] True when the caller that made this list request created the memory store. Other
          #
          #   @param name [String] Human-readable name for the store.
          #
          #   @param resource_arn [String, nil] ARN of the memory store itself, not of an IAM role. It never changes. Null for a
          #
          #   @param updated_at [Time] When the memory store was last changed. Archiving the store sets it too, the fir
          #
          #   @param type [Symbol, :memory_store]
        end
      end
    end
  end
end
