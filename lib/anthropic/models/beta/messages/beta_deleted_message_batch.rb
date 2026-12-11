# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Messages
        # @see Anthropic::Resources::Beta::Messages::Batches#delete
        class BetaDeletedMessageBatch < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   @deprecated Use `message_batch_id` instead; `id` always has the same value.
          #
          #   ID of the Message Batch.
          #
          #   @return [String]
          required :id, String

          # @!attribute message_batch_id
          #   ID of the Message Batch.
          #
          #   @return [String]
          required :message_batch_id, String

          # @!attribute type
          #   Deleted object type.
          #
          #   For Message Batches, this is always `"message_batch_deleted"`.
          #
          #   @return [Symbol, :message_batch_deleted]
          required :type, const: :message_batch_deleted

          # @!method initialize(id:, message_batch_id:, type: :message_batch_deleted)
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Messages::BetaDeletedMessageBatch} for more details.
          #
          #   @param id [String] ID of the Message Batch.
          #
          #   @param message_batch_id [String] ID of the Message Batch.
          #
          #   @param type [Symbol, :message_batch_deleted] Deleted object type.
        end
      end
    end
  end
end
