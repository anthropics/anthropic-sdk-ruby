# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # @see Anthropic::Resources::Beta::Organization::ExternalKeys#delete
        class ExternalKeyDeleteResponse < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   @deprecated Use `external_key_id` instead; `id` always has the same value.
          #
          #   ID of the deleted External Key.
          #
          #   @return [String]
          required :id, String

          # @!attribute external_key_id
          #   ID of the deleted External Key.
          #
          #   @return [String]
          required :external_key_id, String

          # @!attribute type
          #
          #   @return [Symbol, :external_key_deleted]
          required :type, const: :external_key_deleted

          # @!method initialize(id:, external_key_id:, type: :external_key_deleted)
          #   @param id [String] ID of the deleted External Key.
          #
          #   @param external_key_id [String] ID of the deleted External Key.
          #
          #   @param type [Symbol, :external_key_deleted]
        end
      end
    end
  end
end
