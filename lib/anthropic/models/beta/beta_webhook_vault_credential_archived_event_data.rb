# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaWebhookVaultCredentialArchivedEventData < Anthropic::Internal::Type::BaseModel
        # @!attribute id
        #   @deprecated Use the field named for the event's resource instead, such as `session_id` on a
        #   session event.
        #
        #   ID of the resource named by the prefix of `type`.
        #
        #   @return [String]
        required :id, String

        # @!attribute organization_id
        #
        #   @return [String]
        required :organization_id, String

        # @!attribute type
        #
        #   @return [Symbol, :"vault_credential.archived"]
        required :type, const: :"vault_credential.archived"

        # @!attribute vault_credential_id
        #   ID of the vault credential that triggered the event.
        #
        #   @return [String]
        required :vault_credential_id, String

        # @!attribute vault_id
        #   ID of the vault that owns this credential.
        #
        #   @return [String]
        required :vault_id, String

        # @!attribute workspace_id
        #
        #   @return [String]
        required :workspace_id, String

        # @!method initialize(id:, organization_id:, vault_credential_id:, vault_id:, workspace_id:, type: :"vault_credential.archived")
        #   @param id [String] ID of the resource named by the prefix of `type`.
        #
        #   @param organization_id [String]
        #
        #   @param vault_credential_id [String] ID of the vault credential that triggered the event.
        #
        #   @param vault_id [String] ID of the vault that owns this credential.
        #
        #   @param workspace_id [String]
        #
        #   @param type [Symbol, :"vault_credential.archived"]
      end
    end

    BetaWebhookVaultCredentialArchivedEventData = Beta::BetaWebhookVaultCredentialArchivedEventData
  end
end
