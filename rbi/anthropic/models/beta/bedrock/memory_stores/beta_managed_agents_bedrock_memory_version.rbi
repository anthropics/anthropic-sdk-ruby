# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module MemoryStores
          class BetaManagedAgentsBedrockMemoryVersion < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryVersion,
                  Anthropic::Internal::AnyHash
                )
              end

            # Unique identifier for this version (a `memver_...` value).
            sig { returns(String) }
            attr_accessor :id

            # The memory's UTF-8 text content as of this version. `null` when `view=basic`,
            # when `operation` is `deleted`, or when redacted.
            sig { returns(T.nilable(String)) }
            attr_accessor :content

            # Lowercase hex SHA-256 digest of `content` as of this version (64 characters).
            # `null` when `operation` is `deleted` or when redacted.
            sig { returns(T.nilable(String)) }
            attr_accessor :content_sha256

            # Size of `content` in bytes as of this version. `null` when `operation` is
            # `deleted` or when redacted.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :content_size_bytes

            # When this version was written.
            sig { returns(Time) }
            attr_accessor :created_at

            # Who made this change to the memory. Redacting the version doesn't change this
            # field.
            sig do
              returns(
                Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryActor::Variants
              )
            end
            attr_accessor :created_by

            # The ID of the memory that this version belongs to (`mem_...`). It stays valid as
            # a filter after the memory is deleted.
            sig { returns(String) }
            attr_accessor :memory_id

            # ID of the memory store this version belongs to (a `memstore_...` value).
            sig { returns(String) }
            attr_accessor :memory_store_id

            # The kind of change this version records: `created`, `modified`, or `deleted`.
            sig do
              returns(
                Anthropic::Beta::MemoryStores::BetaManagedAgentsMemoryVersionOperation::TaggedSymbol
              )
            end
            attr_accessor :operation

            # The memory's path at the time of this write. `null` when redacted.
            sig { returns(T.nilable(String)) }
            attr_accessor :path

            # When the version was redacted, or `null` if it hasn't been.
            sig { returns(T.nilable(Time)) }
            attr_accessor :redacted_at

            # The caller that redacted this version, or `null` if it has not been redacted.
            # Never a session: no memory tool redacts.
            sig do
              returns(
                T.nilable(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Variants
                )
              )
            end
            attr_accessor :redacted_by

            sig { returns(Symbol) }
            attr_accessor :type

            # One entry in a memory's history on Amazon Bedrock, recording a single change and
            # who made it.
            #
            # Every change to a memory adds one version, whether it came through the API or
            # through a memory tool. Retrieving a redacted version succeeds, with `content`,
            # `path`, `content_size_bytes`, and `content_sha256` set to `null`. Check
            # `redacted_at` to find out whether a version was redacted.
            sig do
              params(
                id: String,
                content: T.nilable(String),
                content_sha256: T.nilable(String),
                content_size_bytes: T.nilable(Integer),
                created_at: Time,
                created_by:
                  T.any(
                    Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockSessionActor::OrHash,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsPersonActor::OrHash,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsRoleActor::OrHash,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsIAMUserActor::OrHash,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsRootUserActor::OrHash
                  ),
                memory_id: String,
                memory_store_id: String,
                operation:
                  Anthropic::Beta::MemoryStores::BetaManagedAgentsMemoryVersionOperation::OrSymbol,
                path: T.nilable(String),
                redacted_at: T.nilable(Time),
                redacted_by:
                  T.nilable(
                    T.any(
                      Anthropic::Beta::Bedrock::BetaManagedAgentsPersonActor::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsRoleActor::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsIAMUserActor::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsRootUserActor::OrHash
                    )
                  ),
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Unique identifier for this version (a `memver_...` value).
              id:,
              # The memory's UTF-8 text content as of this version. `null` when `view=basic`,
              # when `operation` is `deleted`, or when redacted.
              content:,
              # Lowercase hex SHA-256 digest of `content` as of this version (64 characters).
              # `null` when `operation` is `deleted` or when redacted.
              content_sha256:,
              # Size of `content` in bytes as of this version. `null` when `operation` is
              # `deleted` or when redacted.
              content_size_bytes:,
              # When this version was written.
              created_at:,
              # Who made this change to the memory. Redacting the version doesn't change this
              # field.
              created_by:,
              # The ID of the memory that this version belongs to (`mem_...`). It stays valid as
              # a filter after the memory is deleted.
              memory_id:,
              # ID of the memory store this version belongs to (a `memstore_...` value).
              memory_store_id:,
              # The kind of change this version records: `created`, `modified`, or `deleted`.
              operation:,
              # The memory's path at the time of this write. `null` when redacted.
              path:,
              # When the version was redacted, or `null` if it hasn't been.
              redacted_at:,
              # The caller that redacted this version, or `null` if it has not been redacted.
              # Never a session: no memory tool redacts.
              redacted_by:,
              type: :memory_version
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  content: T.nilable(String),
                  content_sha256: T.nilable(String),
                  content_size_bytes: T.nilable(Integer),
                  created_at: Time,
                  created_by:
                    Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryActor::Variants,
                  memory_id: String,
                  memory_store_id: String,
                  operation:
                    Anthropic::Beta::MemoryStores::BetaManagedAgentsMemoryVersionOperation::TaggedSymbol,
                  path: T.nilable(String),
                  redacted_at: T.nilable(Time),
                  redacted_by:
                    T.nilable(
                      Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Variants
                    ),
                  type: Symbol
                }
              )
            end
            def to_hash
            end
          end
        end
      end
    end
  end
end
