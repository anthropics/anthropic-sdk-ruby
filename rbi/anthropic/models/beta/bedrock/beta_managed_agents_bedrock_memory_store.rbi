# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockMemoryStore < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStore,
                Anthropic::Internal::AnyHash
              )
            end

          # The unique ID of the memory store (`memstore_...`). Use it to attach the store
          # to a session.
          sig { returns(String) }
          attr_accessor :id

          # When the memory store was archived. Null if it hasn't been.
          sig { returns(T.nilable(Time)) }
          attr_accessor :archived_at

          # Where the store's memories are kept. It never changes.
          sig do
            returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsManagedMemoryStoreBackend
            )
          end
          attr_reader :backend

          sig do
            params(
              backend:
                Anthropic::Beta::Bedrock::BetaManagedAgentsManagedMemoryStoreBackend::OrHash
            ).void
          end
          attr_writer :backend

          # When the memory store was created.
          sig { returns(Time) }
          attr_accessor :created_at

          # The caller that created the memory store. Null when no creator was recorded.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Variants
              )
            )
          end
          attr_accessor :created_by

          # Free-text description of what the store contains. Empty string when unset.
          sig { returns(String) }
          attr_accessor :description

          # Key-value pairs for your own use.
          sig { returns(T::Hash[Symbol, String]) }
          attr_accessor :metadata

          # Human-readable name for the store.
          sig { returns(String) }
          attr_accessor :name

          # ARN of the memory store itself, not of an IAM role. It never changes. Null for a
          # store that was created without one.
          sig { returns(T.nilable(String)) }
          attr_accessor :resource_arn

          sig { returns(Symbol) }
          attr_accessor :type

          # When the memory store was last changed. Archiving the store sets it too, the
          # first time only.
          sig { returns(Time) }
          attr_accessor :updated_at

          # A `memory_store` on Amazon Bedrock: a named container for agent memories. Attach
          # a store to a session via `resources[]`.
          sig do
            params(
              id: String,
              archived_at: T.nilable(Time),
              backend:
                Anthropic::Beta::Bedrock::BetaManagedAgentsManagedMemoryStoreBackend::OrHash,
              created_at: Time,
              created_by:
                T.nilable(
                  T.any(
                    Anthropic::Beta::Bedrock::BetaManagedAgentsPersonActor::OrHash,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsRoleActor::OrHash,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsIAMUserActor::OrHash,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsRootUserActor::OrHash
                  )
                ),
              description: String,
              metadata: T::Hash[Symbol, String],
              name: String,
              resource_arn: T.nilable(String),
              updated_at: Time,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The unique ID of the memory store (`memstore_...`). Use it to attach the store
            # to a session.
            id:,
            # When the memory store was archived. Null if it hasn't been.
            archived_at:,
            # Where the store's memories are kept. It never changes.
            backend:,
            # When the memory store was created.
            created_at:,
            # The caller that created the memory store. Null when no creator was recorded.
            created_by:,
            # Free-text description of what the store contains. Empty string when unset.
            description:,
            # Key-value pairs for your own use.
            metadata:,
            # Human-readable name for the store.
            name:,
            # ARN of the memory store itself, not of an IAM role. It never changes. Null for a
            # store that was created without one.
            resource_arn:,
            # When the memory store was last changed. Archiving the store sets it too, the
            # first time only.
            updated_at:,
            type: :memory_store
          )
          end

          sig do
            override.returns(
              {
                id: String,
                archived_at: T.nilable(Time),
                backend:
                  Anthropic::Beta::Bedrock::BetaManagedAgentsManagedMemoryStoreBackend,
                created_at: Time,
                created_by:
                  T.nilable(
                    Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Variants
                  ),
                description: String,
                metadata: T::Hash[Symbol, String],
                name: String,
                resource_arn: T.nilable(String),
                type: Symbol,
                updated_at: Time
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
