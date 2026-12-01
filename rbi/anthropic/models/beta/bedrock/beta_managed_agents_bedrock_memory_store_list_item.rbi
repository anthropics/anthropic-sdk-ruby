# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockMemoryStoreListItem < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreListItem,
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

          # When the memory store was created.
          sig { returns(Time) }
          attr_accessor :created_at

          # True when the caller that made this list request created the memory store.
          # Otherwise false.
          sig { returns(T::Boolean) }
          attr_accessor :created_by_me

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

          # A `memory_store` on Amazon Bedrock, as the list of memory stores returns it.
          # This item has only these fields. To read the other fields, such as
          # `description`, `metadata` and `backend`, retrieve the store by its `id`.
          sig do
            params(
              id: String,
              archived_at: T.nilable(Time),
              created_at: Time,
              created_by_me: T::Boolean,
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
            # When the memory store was created.
            created_at:,
            # True when the caller that made this list request created the memory store.
            # Otherwise false.
            created_by_me:,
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
                created_at: Time,
                created_by_me: T::Boolean,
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
