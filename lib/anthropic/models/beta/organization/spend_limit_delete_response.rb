# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # @see Anthropic::Resources::Beta::Organization::SpendLimits#delete
        class SpendLimitDeleteResponse < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   @deprecated Use `spend_limit_id` instead; `id` always has the same value.
          #
          #   @return [String]
          required :id, String

          # @!attribute spend_limit_id
          #   ID of the deleted spend limit.
          #
          #   @return [String]
          required :spend_limit_id, String

          # @!attribute type
          #
          #   @return [Symbol, :spend_limit_deleted]
          required :type, const: :spend_limit_deleted

          # @!method initialize(id:, spend_limit_id:, type: :spend_limit_deleted)
          #   @param id [String]
          #
          #   @param spend_limit_id [String] ID of the deleted spend limit.
          #
          #   @param type [Symbol, :spend_limit_deleted]
        end
      end
    end
  end
end
