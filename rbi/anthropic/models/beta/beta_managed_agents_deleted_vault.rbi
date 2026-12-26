# typed: strong

module Anthropic
  module Models
    BetaManagedAgentsDeletedVault = Beta::BetaManagedAgentsDeletedVault

    module Beta
      class BetaManagedAgentsDeletedVault < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaManagedAgentsDeletedVault,
              Anthropic::Internal::AnyHash
            )
          end

        # @deprecated Use `vault_id` instead; `id` always has the same value.
        #
        # The unique ID of the deleted vault (`vlt_...`).
        sig { returns(String) }
        attr_accessor :id

        sig { returns(Symbol) }
        attr_accessor :type

        # The unique ID of the deleted vault (`vlt_...`).
        sig { returns(String) }
        attr_accessor :vault_id

        # Confirmation of a deleted vault.
        sig do
          params(id: String, vault_id: String, type: Symbol).returns(
            T.attached_class
          )
        end
        def self.new(
          # The unique ID of the deleted vault (`vlt_...`).
          id:,
          # The unique ID of the deleted vault (`vlt_...`).
          vault_id:,
          type: :vault_deleted
        )
        end

        sig { override.returns({ id: String, type: Symbol, vault_id: String }) }
        def to_hash
        end
      end
    end
  end
end
