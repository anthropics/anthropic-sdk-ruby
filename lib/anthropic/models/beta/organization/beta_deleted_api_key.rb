# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # @see Anthropic::Resources::Beta::Organization::APIKeys#delete
        class BetaDeletedAPIKey < Anthropic::Internal::Type::BaseModel
          # @!attribute api_key_id
          #   ID of the deleted API key.
          #
          #   @return [String]
          required :api_key_id, String

          # @!attribute type
          #   Deleted object type. Always `"api_key_deleted"`.
          #
          #   @return [Symbol, :api_key_deleted]
          required :type, const: :api_key_deleted

          # @!method initialize(api_key_id:, type: :api_key_deleted)
          #   A deleted Admin API key.
          #
          #   @param api_key_id [String] ID of the deleted API key.
          #
          #   @param type [Symbol, :api_key_deleted] Deleted object type. Always `"api_key_deleted"`.
        end
      end
    end
  end
end
