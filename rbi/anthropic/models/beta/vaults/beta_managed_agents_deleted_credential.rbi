# typed: strong

module Anthropic
  module Models
    module Beta
      module Vaults
        class BetaManagedAgentsDeletedCredential < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Vaults::BetaManagedAgentsDeletedCredential,
                Anthropic::Internal::AnyHash
              )
            end

          # @deprecated Use `vault_credential_id` instead; `id` always has the same value.
          #
          # The unique ID of the deleted credential (`vcrd_...`).
          sig { returns(String) }
          attr_accessor :id

          sig { returns(Symbol) }
          attr_accessor :type

          # The unique ID of the deleted credential (`vcrd_...`).
          sig { returns(String) }
          attr_accessor :vault_credential_id

          # Confirmation of a deleted credential.
          sig do
            params(
              id: String,
              vault_credential_id: String,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The unique ID of the deleted credential (`vcrd_...`).
            id:,
            # The unique ID of the deleted credential (`vcrd_...`).
            vault_credential_id:,
            type: :vault_credential_deleted
          )
          end

          sig do
            override.returns(
              { id: String, type: Symbol, vault_credential_id: String }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
