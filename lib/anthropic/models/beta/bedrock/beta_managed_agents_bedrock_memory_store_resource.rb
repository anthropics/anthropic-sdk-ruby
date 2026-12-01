# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockMemoryStoreResource < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   Unique identifier of the resource.
          #
          #   @return [String]
          required :id, String

          # @!attribute access
          #   Access mode for the store. `read_write` if the request didn't set it.
          #
          #   @return [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreResource::Access]
          required :access,
                   enum: -> { Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreResource::Access }

          # @!attribute created_at
          #   When the resource was created.
          #
          #   @return [Time]
          required :created_at, Time

          # @!attribute description
          #   Description of the memory store when the session was created. Empty string when
          #   the store has none.
          #
          #   @return [String]
          required :description, String

          # @!attribute instructions
          #   Per-attachment guidance for the agent on how to use this store. Null if unset.
          #
          #   @return [String, nil]
          required :instructions, String, nil?: true

          # @!attribute memory_store_id
          #   ID of the attached memory store (`memstore_...`).
          #
          #   @return [String]
          required :memory_store_id, String

          # @!attribute name
          #   Display name of the memory store when the session was created.
          #
          #   @return [String]
          required :name, String

          # @!attribute type
          #
          #   @return [Symbol, :memory_store]
          required :type, const: :memory_store

          # @!attribute updated_at
          #   When the resource was last updated.
          #
          #   @return [Time]
          required :updated_at, Time

          # @!method initialize(id:, access:, created_at:, description:, instructions:, memory_store_id:, name:, updated_at:, type: :memory_store)
          #   A memory store attached to an agent session on Amazon Bedrock. `name` and
          #   `description` are copied from the memory store when the session is created.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreResource}
          #   for more details.
          #
          #   @param id [String] Unique identifier of the resource.
          #
          #   @param access [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreResource::Access] Access mode for the store. `read_write` if the request didn't set it.
          #
          #   @param created_at [Time] When the resource was created.
          #
          #   @param description [String] Description of the memory store when the session was created. Empty string when
          #
          #   @param instructions [String, nil] Per-attachment guidance for the agent on how to use this store. Null if unset.
          #
          #   @param memory_store_id [String] ID of the attached memory store (`memstore_...`).
          #
          #   @param name [String] Display name of the memory store when the session was created.
          #
          #   @param updated_at [Time] When the resource was last updated.
          #
          #   @param type [Symbol, :memory_store]

          # Access mode for the store. `read_write` if the request didn't set it.
          #
          # @see Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreResource#access
          module Access
            extend Anthropic::Internal::Type::Enum

            READ_WRITE = :read_write
            READ_ONLY = :read_only

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
