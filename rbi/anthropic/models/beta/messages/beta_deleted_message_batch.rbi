# typed: strong

module Anthropic
  module Models
    module Beta
      module Messages
        class BetaDeletedMessageBatch < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Messages::BetaDeletedMessageBatch,
                Anthropic::Internal::AnyHash
              )
            end

          # @deprecated Use `message_batch_id` instead; `id` always has the same value.
          #
          # ID of the Message Batch.
          sig { returns(String) }
          attr_accessor :id

          # ID of the Message Batch.
          sig { returns(String) }
          attr_accessor :message_batch_id

          # Deleted object type.
          #
          # For Message Batches, this is always `"message_batch_deleted"`.
          sig { returns(Symbol) }
          attr_accessor :type

          sig do
            params(id: String, message_batch_id: String, type: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # ID of the Message Batch.
            id:,
            # ID of the Message Batch.
            message_batch_id:,
            # Deleted object type.
            #
            # For Message Batches, this is always `"message_batch_deleted"`.
            type: :message_batch_deleted
          )
          end

          sig do
            override.returns(
              { id: String, message_batch_id: String, type: Symbol }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
