# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module MemoryStores
          # @see Anthropic::Resources::Beta::Bedrock::BedrockMemoryStores::BedrockMemoryVersions#retrieve
          class BetaManagedAgentsBedrockMemoryVersion < Anthropic::Internal::Type::BaseModel
            # @!attribute id
            #   Unique identifier for this version (a `memver_...` value).
            #
            #   @return [String]
            required :id, String

            # @!attribute content
            #   The memory's UTF-8 text content as of this version. `null` when `view=basic`,
            #   when `operation` is `deleted`, or when redacted.
            #
            #   @return [String, nil]
            required :content, String, nil?: true

            # @!attribute content_sha256
            #   Lowercase hex SHA-256 digest of `content` as of this version (64 characters).
            #   `null` when `operation` is `deleted` or when redacted.
            #
            #   @return [String, nil]
            required :content_sha256, String, nil?: true

            # @!attribute content_size_bytes
            #   Size of `content` in bytes as of this version. `null` when `operation` is
            #   `deleted` or when redacted.
            #
            #   @return [Integer, nil]
            required :content_size_bytes, Integer, nil?: true

            # @!attribute created_at
            #   When this version was written.
            #
            #   @return [Time]
            required :created_at, Time

            # @!attribute created_by
            #   Who made this change to the memory. Redacting the version doesn't change this
            #   field.
            #
            #   @return [Anthropic::Models::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockSessionActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor]
            required :created_by,
                     union: -> { Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryActor }

            # @!attribute memory_id
            #   The ID of the memory that this version belongs to (`mem_...`). It stays valid as
            #   a filter after the memory is deleted.
            #
            #   @return [String]
            required :memory_id, String

            # @!attribute memory_store_id
            #   ID of the memory store this version belongs to (a `memstore_...` value).
            #
            #   @return [String]
            required :memory_store_id, String

            # @!attribute operation
            #   The kind of change this version records: `created`, `modified`, or `deleted`.
            #
            #   @return [Symbol, Anthropic::Models::Beta::MemoryStores::BetaManagedAgentsMemoryVersionOperation]
            required :operation,
                     enum: -> { Anthropic::Beta::MemoryStores::BetaManagedAgentsMemoryVersionOperation }

            # @!attribute path
            #   The memory's path at the time of this write. `null` when redacted.
            #
            #   @return [String, nil]
            required :path, String, nil?: true

            # @!attribute redacted_at
            #   When the version was redacted, or `null` if it hasn't been.
            #
            #   @return [Time, nil]
            required :redacted_at, Time, nil?: true

            # @!attribute redacted_by
            #   The caller that redacted this version, or `null` if it has not been redacted.
            #   Never a session: no memory tool redacts.
            #
            #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil]
            required :redacted_by,
                     union: -> { Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity },
                     nil?: true

            # @!attribute type
            #
            #   @return [Symbol, :memory_version]
            required :type, const: :memory_version

            # @!method initialize(id:, content:, content_sha256:, content_size_bytes:, created_at:, created_by:, memory_id:, memory_store_id:, operation:, path:, redacted_at:, redacted_by:, type: :memory_version)
            #   One entry in a memory's history on Amazon Bedrock, recording a single change and
            #   who made it.
            #
            #   Every change to a memory adds one version, whether it came through the API or
            #   through a memory tool. Retrieving a redacted version succeeds, with `content`,
            #   `path`, `content_size_bytes`, and `content_sha256` set to `null`. Check
            #   `redacted_at` to find out whether a version was redacted.
            #
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryVersion}
            #   for more details.
            #
            #   @param id [String] Unique identifier for this version (a `memver_...` value).
            #
            #   @param content [String, nil] The memory's UTF-8 text content as of this version.
            #
            #   @param content_sha256 [String, nil] Lowercase hex SHA-256 digest of `content` as of this version (64 characters).
            #
            #   @param content_size_bytes [Integer, nil] Size of `content` in bytes as of this version.
            #
            #   @param created_at [Time] When this version was written.
            #
            #   @param created_by [Anthropic::Models::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockSessionActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor] Who made this change to the memory.
            #
            #   @param memory_id [String] The ID of the memory that this version belongs to (`mem_...`).
            #
            #   @param memory_store_id [String] ID of the memory store this version belongs to (a `memstore_...` value).
            #
            #   @param operation [Symbol, Anthropic::Models::Beta::MemoryStores::BetaManagedAgentsMemoryVersionOperation] The kind of change this version records: `created`, `modified`, or `deleted`.
            #
            #   @param path [String, nil] The memory's path at the time of this write. `null` when redacted.
            #
            #   @param redacted_at [Time, nil] When the version was redacted, or `null` if it hasn't been.
            #
            #   @param redacted_by [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil] The caller that redacted this version, or `null` if it has not been redacted.
            #
            #   @param type [Symbol, :memory_version]
          end
        end
      end
    end
  end
end
