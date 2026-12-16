# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        # @see Anthropic::Resources::Beta::Bedrock::BedrockMemoryStores#create
        class BetaManagedAgentsBedrockMemoryStore < Anthropic::Internal::Type::BaseModel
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

          # @!attribute backend
          #   Where the store's memories are kept. It never changes.
          #
          #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsManagedMemoryStoreBackend]
          required :backend, -> { Anthropic::Beta::Bedrock::BetaManagedAgentsManagedMemoryStoreBackend }

          # @!attribute created_at
          #   When the memory store was created.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute created_by
          #   The caller that created the memory store. Null when no creator was recorded.
          #
          #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil]
          required :created_by,
                   union: -> { Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity },
                   nil?: true

          # @!attribute description
          #   Free-text description of what the store contains. Empty string when unset.
          #
          #   @return [String]
          required :description, String

          # @!attribute metadata
          #   Key-value pairs for your own use.
          #
          #   @return [Hash{Symbol=>String}]
          required :metadata, Anthropic::Internal::Type::HashOf[String]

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

          # @!method initialize(id:, archived_at:, backend:, created_at:, created_by:, description:, metadata:, name:, resource_arn:, updated_at:, type: :memory_store)
          #   A `memory_store` on Amazon Bedrock: a named container for agent memories. Attach
          #   a store to a session via `resources[]`.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStore} for more
          #   details.
          #
          #   @param id [String] The unique ID of the memory store (`memstore_...`).
          #
          #   @param archived_at [Time, nil] When the memory store was archived. Null if it hasn't been.
          #
          #   @param backend [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsManagedMemoryStoreBackend] Where the store's memories are kept. It never changes.
          #
          #   @param created_at [Time] When the memory store was created.
          #
          #   @param created_by [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil] The caller that created the memory store. Null when no creator was recorded.
          #
          #   @param description [String] Free-text description of what the store contains. Empty string when unset.
          #
          #   @param metadata [Hash{Symbol=>String}] Key-value pairs for your own use.
          #
          #   @param name [String] Human-readable name for the store.
          #
          #   @param resource_arn [String, nil] ARN of the memory store itself, not of an IAM role. It never changes.
          #
          #   @param updated_at [Time] When the memory store was last changed.
          #
          #   @param type [Symbol, :memory_store]
        end
      end
    end
  end
end
