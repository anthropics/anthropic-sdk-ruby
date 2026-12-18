# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      # @see Anthropic::Resources::Beta::Vaults#delete
      class BetaManagedAgentsDeletedVault < Anthropic::Internal::Type::BaseModel
        # @!attribute id
        #   @deprecated Use `vault_id` instead; `id` always has the same value.
        #
        #   The unique ID of the deleted vault (`vlt_...`).
        #
        #   @return [String]
        required :id, String

        # @!attribute type
        #
        #   @return [Symbol, :vault_deleted]
        required :type, const: :vault_deleted

        # @!attribute vault_id
        #   The unique ID of the deleted vault (`vlt_...`).
        #
        #   @return [String]
        required :vault_id, String

        # @!method initialize(id:, vault_id:, type: :vault_deleted)
        #   Confirmation of a deleted vault.
        #
        #   @param id [String] The unique ID of the deleted vault (`vlt_...`).
        #
        #   @param vault_id [String] The unique ID of the deleted vault (`vlt_...`).
        #
        #   @param type [Symbol, :vault_deleted]
      end
    end

    BetaManagedAgentsDeletedVault = Beta::BetaManagedAgentsDeletedVault
  end
end
