# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockMemoryStoreResource < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreResource,
                Anthropic::Internal::AnyHash
              )
            end

          # Unique identifier of the resource.
          sig { returns(String) }
          attr_accessor :id

          # Access mode for the store. `read_write` if the request didn't set it.
          sig do
            returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreResource::Access::TaggedSymbol
            )
          end
          attr_accessor :access

          # When the resource was created.
          sig { returns(Time) }
          attr_accessor :created_at

          # Description of the memory store when the session was created. Empty string when
          # the store has none.
          sig { returns(String) }
          attr_accessor :description

          # Per-attachment guidance for the agent on how to use this store. Null if unset.
          sig { returns(T.nilable(String)) }
          attr_accessor :instructions

          # ID of the attached memory store (`memstore_...`).
          sig { returns(String) }
          attr_accessor :memory_store_id

          # Display name of the memory store when the session was created.
          sig { returns(String) }
          attr_accessor :name

          sig { returns(Symbol) }
          attr_accessor :type

          # When the resource was last updated.
          sig { returns(Time) }
          attr_accessor :updated_at

          # A memory store attached to an agent session on Amazon Bedrock. `name` and
          # `description` are copied from the memory store when the session is created.
          sig do
            params(
              id: String,
              access:
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreResource::Access::OrSymbol,
              created_at: Time,
              description: String,
              instructions: T.nilable(String),
              memory_store_id: String,
              name: String,
              updated_at: Time,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Unique identifier of the resource.
            id:,
            # Access mode for the store. `read_write` if the request didn't set it.
            access:,
            # When the resource was created.
            created_at:,
            # Description of the memory store when the session was created. Empty string when
            # the store has none.
            description:,
            # Per-attachment guidance for the agent on how to use this store. Null if unset.
            instructions:,
            # ID of the attached memory store (`memstore_...`).
            memory_store_id:,
            # Display name of the memory store when the session was created.
            name:,
            # When the resource was last updated.
            updated_at:,
            type: :memory_store
          )
          end

          sig do
            override.returns(
              {
                id: String,
                access:
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreResource::Access::TaggedSymbol,
                created_at: Time,
                description: String,
                instructions: T.nilable(String),
                memory_store_id: String,
                name: String,
                type: Symbol,
                updated_at: Time
              }
            )
          end
          def to_hash
          end

          # Access mode for the store. `read_write` if the request didn't set it.
          module Access
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreResource::Access
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            READ_WRITE =
              T.let(
                :read_write,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreResource::Access::TaggedSymbol
              )
            READ_ONLY =
              T.let(
                :read_only,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreResource::Access::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreResource::Access::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end
      end
    end
  end
end
