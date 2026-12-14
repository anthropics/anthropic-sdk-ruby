# typed: strong

module Anthropic
  module Models
    BetaWebhookVaultCredentialRefreshFailedEventData =
      Beta::BetaWebhookVaultCredentialRefreshFailedEventData

    module Beta
      class BetaWebhookVaultCredentialRefreshFailedEventData < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaWebhookVaultCredentialRefreshFailedEventData,
              Anthropic::Internal::AnyHash
            )
          end

        # @deprecated Use the field named for the event's resource instead, such as `session_id` on a
        # session event.
        #
        # ID of the resource named by the prefix of `type`.
        sig { returns(String) }
        attr_accessor :id

        sig { returns(String) }
        attr_accessor :organization_id

        sig { returns(Symbol) }
        attr_accessor :type

        # ID of the vault credential that triggered the event.
        sig { returns(String) }
        attr_accessor :vault_credential_id

        # ID of the vault that owns this credential.
        sig { returns(String) }
        attr_accessor :vault_id

        sig { returns(String) }
        attr_accessor :workspace_id

        sig do
          params(
            id: String,
            organization_id: String,
            vault_credential_id: String,
            vault_id: String,
            workspace_id: String,
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # ID of the resource named by the prefix of `type`.
          id:,
          organization_id:,
          # ID of the vault credential that triggered the event.
          vault_credential_id:,
          # ID of the vault that owns this credential.
          vault_id:,
          workspace_id:,
          type: :"vault_credential.refresh_failed"
        )
        end

        sig do
          override.returns(
            {
              id: String,
              organization_id: String,
              type: Symbol,
              vault_credential_id: String,
              vault_id: String,
              workspace_id: String
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
